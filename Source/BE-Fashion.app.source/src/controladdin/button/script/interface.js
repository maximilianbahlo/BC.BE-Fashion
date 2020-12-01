/**
 * Sets the color of the button.
 * @param {ControladdinColor} color The color of the button
 */
function Color(color) {
    var button = document.querySelector("button");
    var colorClass = "";

    switch (color) {
        case ControladdinColor.Primary:
            colorClass = "bgcolor-primary";
            break;
        case ControladdinColor.Secondary:
            colorClass = "bgcolor-secondary";
            break;
        case ControladdinColor.Standard:
            colorClass = "bgcolor-standard";
            break;
        case ControladdinColor.Accent:
            colorClass = "bgcolor-accent";
            break;
        case ControladdinColor.Strong:
            colorClass = "bgcolor-strong";
            break;
        case ControladdinColor.Favorable:
            colorClass = "bgcolor-favorable";
            break;
        case ControladdinColor.Ambiguous:
            colorClass = "bgcolor-ambiguous";
            break;
        case ControladdinColor.Unfavorable:
            colorClass = "bgcolor-unfavorable";
            break;
        case ControladdinColor.Attention:
            colorClass = "bgcolor-attention";
            break;
        case ControladdinColor.Subordinate:
            colorClass = "bgcolor-subordinate";
            break;
        case ControladdinColor.Yellow:
            colorClass = "bgcolor-yellow";
            break;
        case ControladdinColor.Green:
            colorClass = "bgcolor-green";
            break;
        case ControladdinColor.Red:
            colorClass = "bgcolor-red";
            break;
        case ControladdinColor.Blue:
            colorClass = "bgcolor-blue";
            break;
        case ControladdinColor.LightGreen:
            colorClass = "bgcolor-lightgreen";
            break;
        case ControladdinColor.Sky:
            colorClass = "bgcolor-sky";
            break;
        case ControladdinColor.Egg:
            colorClass = "bgcolor-egg";
            break;
        case ControladdinColor.Orange:
            colorClass = "bgcolor-orange";
            break;
        case ControladdinColor.Violet:
            colorClass = "bgcolor-violet";
            break;
        case ControladdinColor.Teal:
            colorClass = "bgcolor-teal";
            break;
        case ControladdinColor.Grass:
            colorClass = "bgcolor-grass";
            break;
        case ControladdinColor.Scarlet:
            colorClass = "bgcolor-scarlet";
            break;
    }
    button.className = "cursorinherit ms-nav-button small-font-size fontstack-normal outlinecolor-transparent color-white bdrcolor-transparent " + colorClass;
}

/**
 * Creates the button.
 */
function Create() {
    var controlAddIn = document.getElementById("controlAddIn");
    controlAddIn.classList.add("fontstack-normal");
    controlAddIn.innerHTML = "";
    var button = document.createElement("button");
    button.classList.add("cursorinherit",
        "ms-nav-button",
        "small-font-size",
        "bgcolor-white",
        "bdrcolor-transparent",
        "outlinecolor-transparent"
    );

    button.addEventListener("click", function() {
        Microsoft.Dynamics.NAV.InvokeExtensibilityMethod("OnValidate", []);
    });
    var span = document.createElement("span");
    button.appendChild(span);
    controlAddIn.appendChild(button);
}

/**
 * Disables the button.
 */
function Disable() {
    var button = document.querySelector("button");
    button.classList.add("disabled");
}

/**
 * Enables the button.
 */
function Enable() {
    var button = document.querySelector("button");
    button.classList.remove("disabled");
}

/**
 * Sets the text of the button.
 * @param {String} Text The text of the button.
 */
function Text(Text) {
    var button = document.querySelector("button");
    button.title = Text;
    button.alt = Text;
    var span = document.querySelector("span");
    span.innerText = Text;
}

/**
 * Sets the width of the button.
 * @param {String} Width The width of the button
 */
function Width(Width) {
    var button = document.querySelector("button");
    button.style.width = Width;
}