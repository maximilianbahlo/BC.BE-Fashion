/// <summary>
/// Creates the button.
/// </summary>
function Create() {
    var controlAddIn = document.getElementById("controlAddIn");
    var button = document.createElement("button");
    button.classList.add("cursorinherit",
        "ms-nav-button",
        "thm-popp-a3-bgcolor",
        "thm-popp-a3-bgcolor-1--hover",
        "thm-popp-a3-bgcolor-3--active",
        "thm-popp-a3-color",
        "thm-popp-a3-color-1--hover",
        "thm-popp-a3-color-2--focus",
        "thm-popp-a3-color-3--active",
        "thm-popp-a3-font-stack",
        "thm-popp-a3-font-size",
        "thm-popp-a3-outlinecolor",
        "thm-popp-a3-outlinecolor-2--focus",
        "thm-popp-a3-bdrcolor",
        "thm-popp-a3-bdrcolor-1--hover",
        "thm-popp-a3-bdrcolor-2--focus",
        "thm-popp-a3-bdrcolor-3--active"
    );

    button.addEventListener("click", function() {
        Microsoft.Dynamics.NAV.InvokeExtensibilityMethod("OnClick", []);
    });
    var span = document.createElement("span");
    button.appendChild(span);
    controlAddIn.appendChild(button);
}

/// <summary>
/// Sets the text of the button.
/// </summary>
function Text(Text) {
    var button = document.querySelector("button");
    button.title = Text;
    button.alt = Text;
    var span = document.querySelector("span");
    span.innerText = Text;
}

/// <summary>
/// Sets the width of the button.
/// </summary>
function Width(Width) {
    var button = document.querySelector("button");
    button.style.width = Width;
}