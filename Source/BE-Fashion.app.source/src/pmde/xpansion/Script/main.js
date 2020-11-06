function Initialize() {
    this.xElement = document.createElement("div");
    this.xElement.className = "container-fluid numpad numpad-container";
    this.xElement.id = elementID;
    this.xElementID = elementID;

    this.UpdateElement(initValue);

    // set the presetValue now, in case of closing the NAV page without pressing a button
    //if (typeof Microsoft !== "undefined") {
    //    Microsoft.Dynamics.NAV.InvokeExtensibilityMethod("XpansionControlEvent", [this.xElement.id, "change", this.calculatedValue]);
    //}

    let currentIframe = GetIframe();
    
    if (currentIframe.parentElement.nodeName == "BODY") {
        // Windows-Client
        currentIframe.style.height = "90%";
    }
    else {
        // Web-Client
        let container = parent.document.querySelector(".task-dialog-content-container");
        if (container) {
            currentIframe.style.height = parent.document.defaultView.getComputedStyle(container, '').getPropertyValue('height');
        }
    }
}

function UpdateElement(newValue) {
    let arParams = GetParameterFromString(this, newValue);
    let arglen = arParams.length;
    let str = "";
   
    // params
    let excludeInput = false;
    //let height = "auto";
    let height = "100%";
    let themeClass = "theme-default";

    let row;
    let col;
    let inputRow;
    let inputCol;
    let input;

    for (let i = 0; i < arglen; i++) {
        if (arParams[i + 1] !== undefined) {
            str = newValue.substring(arParams[i][1], arParams[i + 1][1] - 1);
        } else {
            str = newValue.substring(arParams[i][1]);
        }

        // replace parameter delimiter
        str = str.replace(":", "|§|");

        let arg = str.split(/\|\§\|/);
        if (arg.length < 2) {
            alert("Missing argument value. Arguments have to be formed like <argumentname>:<argumentvalue>.");
            continue;
        }

        let argval = arg[1].toLowerCase();

        switch (arg[0].toLowerCase()) {
            case this.initParameters.ExcludeInput: {
                if (argval === "true") {
                    excludeInput = true;
                }
                break;
            }                        
            case this.initParameters.Height: {
                height = argval;
                break;
            }
            case this.initParameters.Keypress: {
                if (argval === "true") {
                    window.top.addEventListener("keypress", e => handleKeyPress(e), false);
                    GetIframe().contentWindow.addEventListener("keypress", e => handleKeyPress(e), false);
                }
                break;
            }                        
            case this.initParameters.Theme: {
                if (argval === "alt") {
                    themeClass = "theme-alt";
                    this.xElement.classList.add("color-bg-dark-neutral-mid");
                    this.xElement.classList.remove("color-bg-light-vivid-high");
                    this.xElement.classList.remove("color-bg-dark-neutral-mid");
                }
                else if (argval === "light") {
                    themeClass = "theme-light";
                    this.xElement.classList.add("color-bg-light-vivid-high");
                    this.xElement.classList.remove("color-bg-dark-neutral-mid");
                    this.xElement.classList.remove("color-bg-dark-neutral-mid");
                }
                else if (argval === "dark") {
                    themeClass = "theme-dark";
                    this.xElement.classList.add("color-bg-dark-neutral-mid");
                    this.xElement.classList.remove("color-bg-light-vivid-high");
                    this.xElement.classList.remove("color-bg-dark-neutral-mid");
                }
                break;
            }                        
            case this.initParameters.Value: {
                if (excludeInput) {
                    alert("You cannot set a default value while the input is missing. Set \"exclude-input:false\" in order to use the default value.");
                } else {
                    if (argval.length > this.inputMaxLength) {
                        alert("The default value is too big to display properly. Please choose a smaller value.");
                    } else {
                        this.calculatedValue = argval;
                    }
                }
                break;
            }                        
            default: {
                alert("Argument value " + arg[0].toLowerCase() + " not supported for type NumPad.");
            }
        }
    }

    if (!excludeInput) {
        input = document.createElement("input");
        input.className = "numpad-input";
        input.id = "numpad-input";
        input.setAttribute("type", "text");
        input.setAttribute("readonly", "readonly");
        input.setAttribute("value", formatValue(this.calculatedValue));
        input.setAttribute("maxlength", this.inputMaxLength.toString());

        inputCol = document.createElement("div");
        inputCol.className = "col-xs-24 col-sm-24 col-md-24 col-lg-24 divcol";
        inputCol.id = "numpad-input-container";
        inputCol.appendChild(input);
        inputRow = document.createElement("div");
        inputRow.className = "row row-xpansion";
        inputRow.appendChild(inputCol);
        this.xElement.appendChild(inputRow);
    }

    for (let i = 1; i <= 14; i++) {
        // create new rows
        if (i % 3 == 1) {
            row = document.createElement("div");
            row.className = "row row-xpansion row-sm";

            // use full height if there is no input field
            if (excludeInput) {
                row.classList.add("exclude-input");
            }
        }

        col = document.createElement("div");
        col.className = "col-xs-8 col-sm-8 col-md-8 col-lg-8 colbtn";

        if (i === 13) {
            col.className = "col-xs-16 col-sm-16 col-md-16 col-lg-16 colbtn";
        }

        col.appendChild(this.CreateButton(i, themeClass));
        row.appendChild(col);
        if (i % 3 == 1) {
            this.xElement.appendChild(row);
        }
    }

    this.xElement.addEventListener("click", (e) => {
        let element = e.target;
        if (e.detail.nodeName === "BUTTON") { element = e.detail; }

        if (element.nodeName === "BUTTON") {
            return this.HandleButtonEvent(element);
        }            
    });

    // Height calculation
    this.xElement.style.height = height;
    if (height.indexOf("%") !== -1) {
        let div = parent.document.querySelector(".task-dialog-content-container");
        let container = parent.document.querySelectorAll('.control-addin-container');
        if (container.length > 0) {
            if (div) {
                this.xElement.style.height = (div.getBoundingClientRect().height * parseInt(height.replace("px", "")) / 100) + "px";
            } else {
                let caf = parent.document.querySelectorAll('.control-addin-form');
                this.xElement.style.height = (caf[caf.length - 1].getBoundingClientRect().height * parseInt(height.replace("px", "")) / 100) + "px";
            }
        } else {
            this.xElement.style.height = ((window.screen.availHeight - 250 - 49) / 100 * parseInt(height.replace("%", ""))) + "px";
        }
    }
}

function handleButtonEvent(button) {
    let newValue = button.getAttribute("value");

    // accept only one comma
    if (this.calculatedValue.indexOf(this.decimalMark) !== -1 && newValue === this.decimalMark) {
        return false;
    }

    // get value from input when present
    if (document.getElementById("numpad-input")) {
        this.calculatedValue = document.getElementById("numpad-input").getAttribute("value");
    }

    let hasSign = (this.calculatedValue.indexOf("-") !== -1) ? true : false;
    let inputLengthWithoutSign = (hasSign === true) ? this.calculatedValue.length - 1 : this.calculatedValue.length;

    switch (newValue) {
        case "reset": {
            if (this.calculatedValue === "0") { return false; }
            this.calculatedValue = "0";
            break;
        }
        case "clear": {
            if (this.calculatedValue === "0") { return false; }
            if (inputLengthWithoutSign <= 1) {
                this.calculatedValue = "0";
            }
            else {
                this.calculatedValue = this.calculatedValue.slice(0, this.calculatedValue.length - 1);
                if (this.calculatedValue === "-0") {
                    this.calculatedValue = "0";
                }
            }
            break;
        }
        case "sign": {
            if (this.calculatedValue === "0") { return false; }
            if (inputLengthWithoutSign <= this.inputMaxLength + 1 && this.calculatedValue !== "0") {
                this.calculatedValue = !hasSign ? "-" + this.calculatedValue : this.calculatedValue.replace("-", "");
            }
            break;
        }
        default: {
            if ((inputLengthWithoutSign >= this.inputMaxLength) ||
                (this.calculatedValue === "0" && newValue === "0")) {
                return false;
            }

            if ((this.calculatedValue !== "0") || (this.calculatedValue === "0" && newValue === this.decimalMark)) {
                this.calculatedValue = this.calculatedValue + newValue;
            }
            else {
                this.calculatedValue = newValue;
            }
        }
    }
    this.calculatedValue = formatValue(this.calculatedValue);

    if (document.getElementById("numpad-input")) {
        document.getElementById("numpad-input").setAttribute("value", this.calculatedValue);
    }

    if (Microsoft) {
        Microsoft.Dynamics.NAV.InvokeExtensibilityMethod("XpansionControlEvent", [this.xElementID, "change", this.calculatedValue]);
    }

    return true;
}

function formatValue(string) {
    string = string.split(".").join("");

    let hasSign = (string.indexOf("-") !== -1) ? true : false;
    let insertPos = string.length;

    // check if decimal mark is present
    let decimalMarkPos = string.indexOf(this.decimalMark);
    if (decimalMarkPos !== -1) {
        insertPos = decimalMarkPos;
    }

    while (insertPos > 3) {
        insertPos = insertPos - 3;
        if (hasSign && insertPos <= 1) {
            break;
        }
        string = insertBetween(string, insertPos, string.length, this.digitGroupingSign);
    }
    return string;
}

function insertBetween(string, start, end, substring) {
    return string.substr(0, start) + substring + string.substr(start, end);
}

function handleKeyPress(e) {
    let element = (e.target || e.srcElement);

    if (this.validKeyCodes.indexOf(e.keyCode) !== -1) {
        forEach(this.xElement.querySelectorAll("button"), (index, button) => {
            if (button.value === String.fromCharCode(e.keyCode)) {
                element = button;
                return;
            }
        });
        this.xElement.dispatchEvent(new CustomEvent("click", {
            detail: element
        }));
    }
}

function createButton(i, themeClass) {
    var button = document.createElement("button");
    button.type = "button";
    button.className = "btn btn-primary btn-xpansion " + themeClass;

    switch (i) {
        case 1: {
            button.value = "sign";
            button.innerHTML = "±";
            break;
        }                
        case 2: {
            button.value = "reset";
            button.innerHTML = "C";
            break;
        }                
        case 3: {
            button.value = "clear";
            button.innerHTML = "⌫";
            break;
        }                
        case 13: {
            button.value = "0";
            button.innerHTML = "0";
            break;
        }                
        case 14: {
            button.value = this.decimalMark;
            button.innerHTML = this.decimalMark;
            break;
        }                
        default: {
            button.value = (i - 3).toString();
            button.innerHTML = (i - 3).toString();
        }
    }
    
    return button;
}