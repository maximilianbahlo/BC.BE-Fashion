/**
 * Creates the SignatureField.
 */
function Create() {
    var controlAddIn = document.getElementById("controlAddIn");
    controlAddIn.classList.add("fontstack-normal");
    controlAddIn.innerHTML = "";
    let canvas = document.createElement("canvas");
    canvas.className = "SignaturePad SignaturePad-default";
    canvas.id = "signature-pad";
    canvas.width = 400;
    canvas.height = 200;
    controlAddIn.appendChild(canvas);
    let sp = new SignaturePad(canvas);
}

/**
 * Validates the content of the SignatureField.
 */
function Validate() {
    var controlAddIn = document.getElementById("controlAddIn");
    let data = controlAddIn.querySelector("canvas").toDataURL();
    Microsoft.Dynamics.NAV.InvokeExtensibilityMethod("OnValidate", [data]);
}

/**
 * Sets the width of the SignatureField.
 * @param {String} Width The width of the SignatureField.
 */
function Width(Width) {
    var canvas = document.querySelector("canvas");
    canvas.width = Width;
}