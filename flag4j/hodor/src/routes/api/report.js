const express = require("express");
const { spawn } = require("child_process");
const path = require('path');

const config = require("../../config");
const verifyToken = require("../../middleware/verifyToken");

const router = express.Router();

router.get("/", verifyToken, (req, res) => {
    spawn('node', [path.join(__dirname, '../../bot.js'), config.adminPassword]);
    res.status(200).send({ success: true });
});

module.exports = router;