const crypto = require("crypto");
const bcrypt = require("bcryptjs");

module.exports = {
    dbURL: process.env.DB_URL || "mongodb://127.0.0.1:27017/hodor",
    dbName: "hodor",
    jwtSecret: crypto.randomBytes(16).toString("hex"),
    adminPassword: crypto.randomBytes(16).toString("hex")
};
