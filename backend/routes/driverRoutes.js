
const express = require('express');
const router = express.Router();

const { protect } = require('../middleware/authMiddleware');
const { allowRoles } = require('../middleware/roleMiddleware');

const {
  getVerificationStatus,
  getMyBuses,
  getActiveTrip,
  startJourney,
  endJourney,
  updateJourneyStatus
} = require('../controllers/driverController');

router.get('/verification-status', protect, allowRoles('driver'), getVerificationStatus);

router.get('/my-buses', protect, allowRoles('driver'), getMyBuses);

router.get('/active-trip', protect, allowRoles('driver'), getActiveTrip);

router.post('/start-journey', protect, allowRoles('driver'), startJourney);

router.patch('/end-journey/:tripId', protect, allowRoles('driver'), endJourney);

router.patch('/journey-status/:tripId', protect, allowRoles('driver'), updateJourneyStatus);

module.exports = router;
