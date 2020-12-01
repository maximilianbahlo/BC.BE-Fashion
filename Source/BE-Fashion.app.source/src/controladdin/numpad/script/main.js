/**
 * Sets the value of the Numpad.
 * @param {number} value The new value of the Numpad.
 */
function setValue(value) {
    let numpadInput = document.getElementById("numpad-input");
    let decimalMark = ",";
    let numpadValue = numpadInput.value;
    let numpadMaxLength = numpadInput.maxLength;
    // accept only one comma
    if (numpadValue.indexOf(decimalMark) !== -1 && value === decimalMark) {
        return false;
    }

    let hasSign = (numpadValue.indexOf("-") !== -1) ? true : false;
    let inputLengthWithoutSign = (hasSign === true) ? numpadValue.length - 1 : numpadValue.length;

    switch (value) {
        case "reset":
            if (numpadValue === "0") { return false; }
            numpadValue = "0";
            break;
        case "clear":
            if (numpadValue === "0") { return false; }
            if (inputLengthWithoutSign <= 1) {
                numpadValue = "0";
            } else {
                numpadValue = numpadValue.slice(0, numpadValue.length - 1);
                if (numpadValue === "-0") {
                    numpadValue = "0";
                }
            }
            break;
        case "sign":
            if (numpadValue === "0") { return false; }
            if (inputLengthWithoutSign <= numpadMaxLength + 1 && numpadValue !== "0") {
                numpadValue = !hasSign ? "-" + numpadValue : numpadValue.replace("-", "");
            }
            break;
        default:
            if ((inputLengthWithoutSign >= numpadMaxLength) ||
                (numpadValue === "0" && value === "0")) {
                return false;
            }

            if ((numpadValue !== "0") || (numpadValue === "0" && value === decimalMark)) {
                numpadValue = numpadValue + value;
            } else {
                numpadValue = value;
            }
    }
    numpadValue = formatValue(numpadValue);

    numpadInput.value = numpadValue;

    Microsoft.Dynamics.NAV.InvokeExtensibilityMethod("OnValidate", [numpadValue]);
}

function formatValue(string) {
    let decimalMark = ",";
    string = string.split(".").join("");

    let digitGroupingSign = ".";
    let hasSign = (string.indexOf("-") !== -1) ? true : false;
    let insertPos = string.length;

    // check if decimal mark is present
    let decimalMarkPos = string.indexOf(decimalMark);
    if (decimalMarkPos !== -1) {
        insertPos = decimalMarkPos;
    }

    while (insertPos > 3) {
        insertPos = insertPos - 3;
        if (hasSign && insertPos <= 1) {
            break;
        }
        string = insertBetween(string, insertPos, string.length, digitGroupingSign);
    }
    return string;
}

function insertBetween(string, start, end, substring) {
    return string.substr(0, start) + substring + string.substr(start, end);
}

function handleKeyPress(e) {
    let element = (e.target || e.srcElement);

    if (Keycode.indexOf(e.keyCode) !== -1) {
        forEach(document.querySelectorAll("button"), (index, button) => {
            if (button.value === String.fromCharCode(e.keyCode)) {
                element = button;
                return;
            }
        });
        document.dispatchEvent(new CustomEvent("click", {
            detail: element
        }));
    }
}

function createButton(i) {
    let button = document.createElement("button");
    let decimalMark = ",";
    button.type = "button";
    button.classList.add("cursorinherit",
        "ms-nav-button",
        "largest-font-size",
        "bgcolor-primary",
        "outlinecolor-transparent"
    );
    button.style.width = (document.getElementById("controlAddIn").offsetWidth / 3) - 7 + "px";

    button.addEventListener("click", function(e) {
        setValue(button.value);
    });

    switch (i) {
        case 10:
            button.value = "sign";
            button.innerHTML = "±";
            break;
        case 11:
            button.value = "0";
            button.innerHTML = "0";
            break;
        case 12:
            button.value = decimalMark;
            button.innerHTML = decimalMark;
            break;
        default:
            button.value = i.toString();
            button.innerHTML = i.toString();
    }

    return button;
}