function Color(color) {
    let controlAddIn = document.getElementById("controlAddIn");
    let buttons = controlAddIn.querySelectorAll("button");
    let colorClass = "bgcolor-primary";
    let defaultClass = "";

    for (let i = 0, l = buttons[0].classList.length; i < l; ++i) {
        if (/bgcolor-.*/.test(buttons[0].classList[i])) {
            defaultClass = buttons[0].classList[i];
            break;
        }
    }

    switch (color) {
        case ControladdinColor.Accent:
            {
                colorClass = "bgcolor-accent";
                break;
            }
        case ControladdinColor.Ambiguous:
            {
                colorClass = "bgcolor-ambiguous";
                break;
            }
        case ControladdinColor.Blue:
            {
                colorClass = "bgcolor-blue";
                break;
            }
        case ControladdinColor.Egg:
            {
                colorClass = "bgcolor-egg";
                break;
            }
        case ControladdinColor.Favorable:
            {
                colorClass = "bgcolor-favorable";
                break;
            }
        case ControladdinColor.Grass:
            {
                colorClass = "bgcolor-grass";
                break;
            }
        case ControladdinColor.Green:
            {
                colorClass = "bgcolor-green";
                break;
            }
        case ControladdinColor.LightGreen:
            {
                colorClass = "bgcolor-lightgreen";
                break;
            }
        case ControladdinColor.Orange:
            {
                colorClass = "bgcolor-orange";
                break;
            }
        case ControladdinColor.Primary:
            {
                colorClass = "bgcolor-primary";
                break;
            }
        case ControladdinColor.Red:
            {
                colorClass = "bgcolor-red";
                break;
            }
        case ControladdinColor.Scarlet:
            {
                colorClass = "bgcolor-scarlet";
                break;
            }
        case ControladdinColor.Secondary:
            {
                colorClass = "bgcolor-secondary";
                break;
            }
        case ControladdinColor.Sky:
            {
                colorClass = "bgcolor-sky";
                break;
            }
        case ControladdinColor.Standard:
            {
                colorClass = "bgcolor-standard";
                break;
            }
        case ControladdinColor.Strong:
            {
                colorClass = "bgcolor-strong";
                break;
            }
        case ControladdinColor.Subordinate:
            {
                colorClass = "bgcolor-subordinate";
                break;
            }
        case ControladdinColor.Teal:
            {
                colorClass = "bgcolor-teal";
                break;
            }
        case ControladdinColor.Unfavorable:
            {
                colorClass = "bgcolor-unfavorable";
                break;
            }
        case ControladdinColor.Violet:
            {
                colorClass = "bgcolor-violet";
                break;
            }
        case ControladdinColor.Yellow:
            {
                colorClass = "bgcolor-yellow";
                break;
            }
        default:
            {
                alert("Color " + color + " is not a valid color.");
            }
    }

    buttons.forEach((button, index) => {
        button.classList.remove(defaultClass);
        button.classList.add(colorClass);
    });
}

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
    input.style.width = controlAddIn.offsetWidth - 30 - 45 + 3 + 30 + "px";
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
    getIframe().contentWindow.addEventListener("keypress", e => handleKeyPress(e), false);
}

/**
 * Sets the value of the Numpad.
 * @param {number} value The value of the Numpad.
 */
function Value(value) {
    document.getElementById("numpad-input").value = value;
}