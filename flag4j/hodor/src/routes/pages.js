const express = require("express");

const router = express.Router();


router.get("/", (req, res) => {
    res.render("home");
});

router.get("/login", (req, res) => {
    res.render("login");
});

router.get("/register", (req, res) => {
    res.render("register");
});

router.get("/profile", (req, res) => {
    res.render("profile");
});

router.get("/files", (req, res) => {
    res.render("files");
});

router.get("/file", (req, res) => {
    res.render("files");
});

router.get("/upload", (req, res) => {
    res.render("upload");
});

router.all("*", (req, res) => {
    res.render("404");   
});

module.exports = router;