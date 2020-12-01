/**
 * Creates the Numpad.
 */
function Create() {
    let controlAddIn = document.getElementById("controlAddIn");
    controlAddIn.classList.add("fontstack-normal");
    controlAddIn.innerHTML = "";
    let numpad = document.createElement("div");
    numpad.className = "displayflex";

    let input = document.createElement("input");
    input.className = "numpad-input largest-font-size";
    input.style.width = controlAddIn.offsetWidth - 30 - 45 + 3 + "px";
    input.id = "numpad-input";
    input.type = "text";
    input.readOnly = true;
    // input.value = formatValue(calculatedValue);
    input.value = "0";
    input.maxLength = 10;
    numpad.appendChild(input);
    let icon = document.createElement("span");
    icon.className = "large-plus-font-size numpad-icon";
    icon.innerHTML = "⌫";
    icon.value = "clear";
    icon.addEventListener("click", function() {
        setValue(icon.value);
    });
    numpad.appendChild(icon);
    controlAddIn.appendChild(numpad);

    let row = null;
    for (let i = 1; i <= 12; i++) {
        // create new rows
        if (i % 3 == 1) {
            row = document.createElement("div");
            row.className = "displayflex";
        }
        row.appendChild(createButton(i));
        if (i % 3 == 1) {
            controlAddIn.appendChild(row);
        }
    }

    // window.top.addEventListener("keypress", e => handleKeyPress(e), false);
    // getIframe().contentWindow.addEventListener("keypress", e => handleKeyPress(e), false);
}

/**
 * Sets the value of the Numpad.
 * @param {number} value The value of the Numpad.
 */
function Value(value) {
    document.getElementById("numpad-input").value = value;
}