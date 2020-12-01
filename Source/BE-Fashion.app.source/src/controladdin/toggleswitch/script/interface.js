/**
 * Creates the ToggleSwitch.
 */
function Create() {
    var controlAddIn = document.getElementById("controlAddIn");
    controlAddIn.classList.add("fontstack-normal");
    controlAddIn.innerHTML = "";

    var toggleText = document.createElement("div");
    var toggleTextSpan = document.createElement("span");
    toggleTextSpan.className = "toggleswitch-text small-font-size";
    toggleText.appendChild(toggleTextSpan);
    var div = document.createElement("div");
    div.className = "input-wrapper bgcolor-white outlinecolor-transparent";
    div.role = "checkbox";
    div.style.ariaHidden = "false";
    div.style.ariaChecked = "false";
    // div.style.ariaDisabled = "false"; // edit
    div.style.ariaDisabled = "true"; // disabled
    div.tabIndex = 0;

    var input = document.createElement("input");
    input.type = "checkbox";
    input.id = "checkbox_" + Date.now();
    input.className = "cursorinherit bgcolor-white bdrcolor-primary"; // edit
    // input.disabled = "disabled"; // disabled
    input.tabIndex = -1;
    input.style.ariaHidden = "false";

    var label = document.createElement("label");
    label.className = "toggleswitch toggle-off";
    label.setAttribute("for", input.id);
    label.addEventListener("click", function() {
        if (label.classList.contains("toggle-off")) {
            label.classList.remove("toggle-off");
        } else {
            label.classList.add("toggle-off");
        }
        Microsoft.Dynamics.NAV.InvokeExtensibilityMethod("OnValidate", [!input.checked]);
    });
    div.appendChild(toggleText);
    div.appendChild(input);
    div.appendChild(label);
    controlAddIn.appendChild(div);
}

/**
 * Disables the ToggleSwitch.
 */
function Disable() {

}

/**
 * Enables the ToggleSwitch.
 */
function Enable() {

}

/**
 * Sets the state of the ToggleSwitch.
 * @param {boolean} state The state of the ToggleSwitch.
 */
function State(state) {
    if (state) {
        document.querySelector("label").classList.remove("toggle-off");
        document.querySelector("input").checked = "checked";
    } else {
        document.querySelector("label").classList.add("toggle-off");
        document.querySelector("input").removeAttribute("checked");
    }
}

/**
 * Sets the text of the ToggleSwitch.
 * @param {string} text The text of the ToggleSwitch.
 */
function Text(text) {
    var span = document.querySelector(".toggleswitch-text");
    span.innerText = text;
}