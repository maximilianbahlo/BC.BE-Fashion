/// <summary>
/// Creates the ToggleSwitch.
/// </summary>
function Create() {
    var controlAddIn = document.getElementById("controlAddIn");
    var div = document.createElement("div");
    div.className = "input-wrapper";
    div.role = "checkbox";
    div.style.ariaHidden = "false";
    div.style.ariaChecked = "false";
    // div.style.ariaDisabled = "false"; // edit
    div.style.ariaDisabled = "true"; // disabled
    div.tabIndex = 0;

    var input = document.createElement("input");
    input.type = "checkbox";
    // input.className = "cursorinherit booleancontrol-edit thm-cont-g0-bgcolor"; // edit
    input.className = "booleancontrol-read thm-cont-g0-bgcolor"; // readonly
    input.disabled = "disabled"; // disabled
    input.tabIndex = -1;
    // input.style.ariaHidden = "false"; // edit
    input.style.ariaHidden = "true"; // disabled

    var label = document.createElement("label");
    label.classList.add("booleancontrol-toggle-switch",
        "thm-cont-g4-bgcolor-1--pseudo_before",
        "thm-cont-g4-bgcolor-2--hover--states_disabled--pseudo_before",
        "thm-cont-g4-bgcolor-2--hover--states_disabled__toggle-off--pseudo_after",
        "thm-cont-g4-bgcolor-2--states_disabled--pseudo_before",
        "thm-cont-g4-bgcolor-2--states_disabled__toggle-off--pseudo_after",
        "thm-cont-g4-bgcolor-3",
        "thm-cont-g4-bgcolor-3--hover--states_disabled",
        "thm-cont-g4-bgcolor-3--hover--states_disabled--pseudo_after",
        "thm-cont-g4-bgcolor-3--hover--states_disabled__toggle-off",
        "thm-cont-g4-bgcolor-3--hover--states_disabled__toggle-off--pseudo_before",
        "thm-cont-g4-bgcolor-3--pseudo_after",
        "thm-cont-g4-bgcolor-3--states_disabled",
        "thm-cont-g4-bgcolor-3--states_disabled__toggle-off",
        "thm-cont-g4-bgcolor-3--states_toggle-off",
        "thm-cont-g4-bgcolor-3--states_toggle-off--pseudo_before",
        "thm-cont-g4-bgcolor-3--states_disabled__toggle-off--pseudo_before",
        "thm-cont-g4-bgcolor-3--states_disabled--pseudo_before",
        "thm-cont-g4-bgcolor-3--states_disabled--pseudo_after",
        "thm-cont-g4-bgcolor-4--states_toggle-off--pseudo_after",
        "thm-cont-g4-bgcolor-5--hover--states_toggle-off--pseudo_after",
        "thm-cont-g4-bdrcolor-2--hover--states_disabled__toggle-off--pseudo_before",
        "thm-cont-g4-bdrcolor-2--states_disabled__toggle-off--pseudo_before",
        "thm-cont-g4-bdrcolor-3--hover--states_disabled--pseudo_before",
        "thm-cont-g4-bdrcolor-3--pseudo_before",
        "thm-cont-g4-bdrcolor-3--states_disabled--pseudo_before",
        "thm-cont-g4-bdrcolor-4--states_toggle-off--pseudo_before",
        "thm-cont-g4-bdrcolor-5--hover--states_toggle-off--pseudo_before",
        "thm-cont-g4-outlinecolor-2--focus",
        "toggle-off"
    );

    input.appendChild(label);
    div.appendChild(input);
    controlAddIn.appendChild(div);
    // <
    // div class = "input-wrapper"
    // id = "b2feee"
    // role = "checkbox"
    // aria - hidden = "false"
    // aria - label = "Stammhaus, "
    // aria - checked = "false"
    // aria - disabled = "false"
    // tabindex = "0"
    // title = "" > < input type = "checkbox"
    // class = "cursorinherit booleancontrol-edit thm-cont-g0-bgcolor"
    // tabindex = "-1"
    // aria - hidden = "true"
    // id = "checkbox_b2feee" > < label class = "booleancontrol-toggle-switch thm-cont-g4-bgcolor-3 thm-cont-g4-bgcolor-1--pseudo_before thm-cont-g4-bgcolor-3--states_toggle-off thm-cont-g4-bgcolor-3--states_toggle-off--pseudo_before thm-cont-g4-bgcolor-3--states_disabled thm-cont-g4-bgcolor-3--hover--states_disabled thm-cont-g4-bgcolor-2--hover--states_disabled--pseudo_before thm-cont-g4-bgcolor-2--states_disabled--pseudo_before thm-cont-g4-bgcolor-3--states_disabled__toggle-off thm-cont-g4-bgcolor-3--states_disabled__toggle-off--pseudo_before thm-cont-g4-bgcolor-3--hover--states_disabled__toggle-off thm-cont-g4-bgcolor-3--hover--states_disabled__toggle-off--pseudo_before thm-cont-g4-bgcolor-3--states_disabled--pseudo_before thm-cont-g4-bdrcolor-3--pseudo_before thm-cont-g4-bdrcolor-4--states_toggle-off--pseudo_before thm-cont-g4-bdrcolor-3--states_disabled--pseudo_before thm-cont-g4-bdrcolor-3--hover--states_disabled--pseudo_before thm-cont-g4-bdrcolor-2--states_disabled__toggle-off--pseudo_before thm-cont-g4-bdrcolor-2--hover--states_disabled__toggle-off--pseudo_before thm-cont-g4-bdrcolor-5--hover--states_toggle-off--pseudo_before thm-cont-g4-outlinecolor-2--focus thm-cont-g4-bgcolor-3--pseudo_after thm-cont-g4-bgcolor-4--states_toggle-off--pseudo_after thm-cont-g4-bgcolor-3--states_disabled--pseudo_after thm-cont-g4-bgcolor-3--hover--states_disabled--pseudo_after thm-cont-g4-bgcolor-2--states_disabled__toggle-off--pseudo_after thm-cont-g4-bgcolor-2--hover--states_disabled__toggle-off--pseudo_after thm-cont-g4-bgcolor-5--hover--states_toggle-off--pseudo_after toggle-off"
    // for = "checkbox_b2feee" > < /label></div >
}