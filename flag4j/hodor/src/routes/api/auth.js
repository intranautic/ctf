const express = require("express");
const bcrypt = require("bcryptjs");
const jwt = require("jsonwebtoken");
const config = require("../../config");
const User = require("../../models/user");

const router = express.Router();


router.post("/register", (req, res) => {
    const { username, password } = req.body;
    if (password.length < 8) return res.status(400).send({ success: false, message: "Password must be at least 8 characters long." });
    const hashedPassword = bcrypt.hashSync(password, 8);

    return User.findOne({ username }).then((user) => {
        if (user) return res.status(400).send({ success: false, message: "User already exists." });

        User.create({ username, password: hashedPassword }).then((user) => {
            const token = jwt.sign({ id: user._id }, config.jwtSecret, {
                expiresIn: 86400 // 24 hours
            });

            return res.status(200).send({ success: true, token: token });
        }).catch(err => {
            return res.status(500).send({ success: false, message: "Server error." });
        });
    }).catch(err => {
        return res.status(500).send({ success: false, message: "Server error." });
    })
});

router.post("/login", (req, res) => {
    const { username, password } = req.body;

    return User.findOne({ username }).then((user) => {
        if (!user) return res.status(404).send({ success: false, message: "User not found." });

        const passwordIsValid = bcrypt.compareSync(password, user.password);
        if (!passwordIsValid) return res.status(401).send({ success: false, message: "Invalid password." });

        const token = jwt.sign({ id: user._id }, config.jwtSecret, {
            expiresIn: 86400 // 24 hours
        });

        return res.status(200).send({ success: true, token: token });
    }).catch(err => {
        return res.status(500).send({ success: false, message: "Server error." });
    });
});


module.exports = router;
