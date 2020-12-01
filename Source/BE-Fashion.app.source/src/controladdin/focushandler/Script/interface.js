/**
 * Sets the focus on a specific element.
 * @param {string} ElementId The id or the caption of the element to focus on.
 */
function Focus(ElementId) {
    var focusElement = null;
    focusElement = document.querySelector('#' + ElementId);

    if (focusElement === null) {
        // make sure to look in the current (topmost) page for the anchor
        var anchors = parent.document.querySelectorAll("a.ms-nav-edit-control-caption");
        var aLength = anchors.length;
        for (var i = 0; i < aLength; i++) {
            if (anchors[i].innerText === elementID) {
                var input = anchors[i].parentElement.querySelector("input");
                if (input !== null && input.nodeName === "INPUT") {
                    focusElement = input;
                    break;
                }
            }
        }
    }
    focusElement.focus();
}