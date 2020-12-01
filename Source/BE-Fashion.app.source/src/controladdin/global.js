/**
 * Gets the current IFrame.
 * @returns HTMLIFrameElement The current IFrame.
 */
function getIframe() {
    var iframes = parent.document.querySelectorAll("iframe");
    for (var i = 0; i < iframes.length; i++) {
        if (iframes[i].contentDocument.isEqualNode(document)) {
            return iframes[i];
        }
    }
}

/**
 * Hides the IFrame containing the control add-in.
 */
function hideIframe() {
    var iframe = getIframe();
    iframe.style.display = "none";
}