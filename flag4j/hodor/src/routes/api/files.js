const express = require("express");
const crypto = require("crypto");
const path = require("path");
const fs = require("fs");
const verifyToken = require("../../middleware/verifyToken");
const File = require("../../models/file");

const router = express.Router();

router.get("/", verifyToken, (req, res) => {
    File.find({}).select("-path").select("-owner").then((files) => {
        res.json({ success: true, data: files });  
    }).catch((err) => {
        res.status(500).send({ success: false, message: "Error fetching files." });
    });
});

router.get("/me", verifyToken, (req, res) => {
    File.find({ owner: req.userId }).select("-path").then((files) => {
        res.json({ success: true, data: files });  
    }).catch((err) => {
        res.status(500).send({ success: false, message: "Error fetching files." });
    });
});
    
router.post("/upload", verifyToken, (req, res) => {
    const { filename, content, userId } = req.body;
    if (content.length === 0) return res.status(400).send({ success: false, message: "No file content provided." });
    else if (content.length > 5 * 1_000_000) return res.status(400).send({ success: false, message: "File size exceeds 5MB." });

    const randomFilename = Date.now() + '-' + crypto.randomBytes(10).toString('hex');
    const fileBuffer = Buffer.from(content, 'base64');
    const uploadPath = path.join(__dirname, '../../public/uploads/', randomFilename);

    fs.writeFile(uploadPath, fileBuffer, (err) => {
        if (err) return res.status(500).send({ success: false, message: "Error saving the file."});
        const newFile = new File({
            filename: filename,
            path: uploadPath,
            owner: userId
        });

        newFile.save().then((file) => {
            res.status(200).json({ success: true });
        }).catch((err) => {
            res.status(500).send({ success: false, message: "Error during file data processing."});
        });
    });
});

router.get("/:fileId", verifyToken, (req, res) => {
    const fileId = req.params.fileId;

    File.findOne({ _id: fileId }).then((file) => {
        if (!file) return res.status(404).send("File not found.");
        res.sendFile(file.path);
    }).catch((err) => {
        res.status(500).send("Error retrieving the file.");
    });
});

router.delete("/:fileId", verifyToken, (req, res) => {
    const fileId = req.params.fileId;

    File.deleteOne({ _id: fileId }).then((file) => {
        if (!file) return res.status(404).send("File not found.");
        res.json({ success: true, message: "File deleted successfully." });
    }).catch((err) => {
        res.status(500).send("Error retrieving the file.");
    });
});

module.exports = router;
