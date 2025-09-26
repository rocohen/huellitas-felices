const express = require("express");
const router = express.Router();
const controller = require("../controllers/health_controller.js");

router.get("/", controller.getHealth);

module.exports = router;