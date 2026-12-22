const mongoose = require("mongoose");
const Schema = mongoose.Schema;

const fileSchema = new Schema({
    filename: String,
    path: String,
    owner: {
        type: Schema.Types.ObjectId,
        ref: "User"
    },
    creation_date: {
        type: Date,
        default: Date.now
    }
});

module.exports = mongoose.model("File", fileSchema);
