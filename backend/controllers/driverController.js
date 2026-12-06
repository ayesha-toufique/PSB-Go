
const Bus = require('../models/Bus');
const Trip = require('../models/Trip');

// Get driver verification status
exports.getVerificationStatus = async (req, res) => {
  res.json({
    verificationStatus: req.user.driverDetails?.verificationStatus || 'pending',
    rejectionReason: req.user.driverDetails?.rejectionReason || '',
    verifiedAt: req.user.driverDetails?.verifiedAt || null
  });
};

// Get buses assigned to logged-in driver
exports.getMyBuses = async (req, res, next) => {
  try {
    const buses = await Bus.find({
      driver: req.user._id
    }).populate('currentRoute');

    res.json({ buses });
  } catch (error) {
    next(error);
  }
};

// Get logged-in driver's active journey
exports.getActiveTrip = async (req, res, next) => {
  try {
    const trip = await Trip.findOne({
      driver: req.user._id,
      status: 'ongoing'
    }).populate('bus route');

    res.json({ trip });
  } catch (error) {
    next(error);
  }
};

// Start a journey
exports.startJourney = async (req, res, next) => {
  try {
    const { busId, routeId } = req.body;

    if (!busId || !routeId) {
      return res.status(400).json({
        message: 'Bus and route are required.'
      });
    }

    const bus = await Bus.findOne({
      _id: busId,
      driver: req.user._id
    });

    if (!bus) {
      return res.status(404).json({
        message: 'Selected bus is not assigned to you.'
      });
    }

    const existingTrip = await Trip.findOne({
      driver: req.user._id,
      status: 'ongoing'
    });

    if (existingTrip) {
      return res.status(400).json({
        message: 'You already have an active journey.'
      });
    }

    const trip = await Trip.create({
      bus: busId,
      route: routeId,
      driver: req.user._id,
      status: 'ongoing',
      startedAt: new Date()
    });

    await trip.populate('bus route');

    res.status(201).json({
      message: 'Journey started successfully.',
      trip
    });
  } catch (error) {
    next(error);
  }
};

// End a journey
exports.endJourney = async (req, res, next) => {
  try {
    const trip = await Trip.findOne({
      _id: req.params.tripId,
      driver: req.user._id,
      status: 'ongoing'
    });

    if (!trip) {
      return res.status(404).json({
        message: 'Active journey not found.'
      });
    }

    trip.status = 'completed';
    trip.endedAt = new Date();

    await trip.save();

    res.json({
      message: 'Journey completed successfully.',
      trip
    });
  } catch (error) {
    next(error);
  }
};

// Update journey status
exports.updateJourneyStatus = async (req, res, next) => {
  try {
    const { status } = req.body;

    if (!['ongoing', 'completed', 'cancelled'].includes(status)) {
      return res.status(400).json({
        message: 'Invalid journey status.'
      });
    }

    const trip = await Trip.findOne({
      _id: req.params.tripId,
      driver: req.user._id
    });

    if (!trip) {
      return res.status(404).json({
        message: 'Journey not found.'
      });
    }

    trip.status = status;

    if (status === 'ongoing' && !trip.startedAt) {
      trip.startedAt = new Date();
    }

    if (['completed', 'cancelled'].includes(status)) {
      trip.endedAt = new Date();
    }

    await trip.save();

    res.json({
      message: 'Journey status updated.',
      trip
    });
  } catch (error) {
    next(error);
  }
};
