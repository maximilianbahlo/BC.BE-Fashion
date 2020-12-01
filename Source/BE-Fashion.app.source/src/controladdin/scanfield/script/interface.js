/**
 * Creates the ScanField.
 */
function Create() {
    let controlAddIn = document.getElementById("controlAddIn");
    controlAddIn.classList.add("fontstack-normal");
    controlAddIn.innerHTML = "";
    let input = document.createElement("input");
    controlAddIn.appendChild(input);
}

/**
 * Disables the ScanField.
 */
function Disable() {
    let controlAddIn = document.getElementById("controlAddIn");
    let input = controlAddIn.querySelector("input");
    input.disabled = true;
}

/**
 * Enables the ScanField.
 */
function Enable() {
    let controlAddIn = document.getElementById("controlAddIn");
    let input = controlAddIn.querySelector("input");
    input.disabled = false;
}

/**
 * Sets the placeholder value of the ScanField.
 * @param {string} placeholder The placeholder value of the ScanField.
 */
function Placeholder(placeholder) {
    let controlAddIn = document.getElementById("controlAddIn");
    let input = controlAddIn.querySelector("input");
    input.placeholder = placeholder;
}

/**
 * Sets the text of the ScanField.
 * @param {string} text The text of the ScanField.
 */
function Text(text) {
    let controlAddIn = document.getElementById("controlAddIn");
    let input = controlAddIn.querySelector("input");
    input.value = text;
}

/**
 * Sets the title of the ScanField.
 * @param {string} title The title of the ScanField.
 */
function Title(title) {

}