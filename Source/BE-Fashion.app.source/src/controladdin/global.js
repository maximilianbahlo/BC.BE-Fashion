function hideIframe() {
    var iframes = parent.document.querySelectorAll("iframe");
    for (var i = 0; i < iframes.length; i++) {
        if (iframes[i].contentDocument.isEqualNode(document)) {
            iframes[i].style.display = "none";
            break;
        }
    }
}