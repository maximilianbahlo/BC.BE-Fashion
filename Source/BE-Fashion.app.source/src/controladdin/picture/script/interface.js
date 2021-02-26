/**
 * Sets the caption of the Picture.
 * @param {string} caption The caption of the Picture.
 */
function Caption(caption) {

}

/**
 * Creates the Picture.
 */
function Create() {
    let controlAddIn = document.getElementById("controlAddIn");
    controlAddIn.classList.add("fontstack-normal");
    controlAddIn.innerHTML = "";
    let picture = document.createElement("picture");
    controlAddIn.appendChild(picture);
}

/**
 * Sets the height of the Picture.
 * @param {string} height The height of the Picture.
 */
function Height(height) {
    let picture = document.querySelector("picture");
    if (picture) {
        picture.height = height;
    }
}

/**
 * Sets the source of the picture.
 * @param {string} source The Base64 encoded source of the Picture.
 */
function Source(source) {

}

/**
 * Sets the width of the Picture.
 * @param {string} width The width of the Picture.
 */
function Width(width) {
    let picture = document.querySelector("picture");
    if (picture) {
        picture.width = width;
    }
}