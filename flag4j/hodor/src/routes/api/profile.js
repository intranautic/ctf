const express = require("express");
const bcrypt = require("bcryptjs");
const verifyToken = require("../../middleware/verifyToken");
const User = require("../../models/user");

const router = express.Router();

router.get("/", verifyToken, (req, res) => {
    User.findOne({ _id: req.userId }).select("-password").then((user) => {
        if (!user) return res.status(404).send({ success: false, message: "User not found." });

        if (user.isAdmin) {
            return res.status(200).send({ success: true, data: user, flag: process.env.FLAG_2 });
        }
        res.status(200).send({ success: true, data: user, flag: null });
    }).catch(err => {
        res.status(500).send({ success: false, message: "Server error." });
    });
});

router.put("/", verifyToken, (req, res) => {
    const { username, currentPassword, password } = req.body;

    User.findOne({ _id: req.userId }).then((user) => {
        if (!user) return res.status(404).send({ success: false, message: "User not found." });
        
        const passwordIsValid = bcrypt.compareSync(currentPassword, user.password);
        if (!passwordIsValid) return res.status(401).send({ success: false, message: "Invalid current password." });

        let updateFields = {};
        if (username) updateFields.username = username;
        if (password) updateFields.password = bcrypt.hashSync(password, 8);
    
        User.updateOne({ _id: req.userId }, { $set: updateFields }).then(() => {
            return res.status(200).send({ success: true });
        }).catch(err => {
            return res.status(500).send({ success: false, message: "Server error." });
        });
    }).catch(err => {
        return res.status(500).send({ success: false, message: "Server error." });
    });
});

module.exports = router;
