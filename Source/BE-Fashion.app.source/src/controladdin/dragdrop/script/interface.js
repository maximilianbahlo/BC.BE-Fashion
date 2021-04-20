var language = navigator.userLanguage || navigator.language;
var dropAreaText = (language === "de" || language === "de-DE") ? "Hochzuladende Dateien hierhin verschieben" : "Move files here to upload";

function Create() {
    var el = document.createElement("section");
    el.className = "DragDrop DragDrop-container";

    var article = document.createElement("article");

    var droparea = document.createElement("div");
    droparea.id = "droparea";
    droparea.className = "droppable";

    var image = document.createElement("span");
    image.className = "glyph glyph-open-file type-t2 droparea-image";
    image.setAttribute("aria-hidden", "true");
    droparea.appendChild(image);

    var text = document.createElement("div");
    text.className = "center droparea-text";
    text.innerText = dropAreaText;
    droparea.appendChild(text);

    var filename = document.createElement("div");
    filename.className = "center droparea-file";
    droparea.appendChild(filename);

    var progressbar = document.createElement("div");
    progressbar.id = "progressbar";

    var progress = document.createElement("div");
    progress.className = "percent";
    progress.nodeValue = "0%";
    progressbar.appendChild(progress);

    droparea.appendChild(progressbar);
    article.appendChild(droparea);

    el.appendChild(article);

    document.getElementById("controlAddIn").appendChild(el);

    console.log("handleDragDrop");
    handleDragDrop();
}

function ReadyForData(data) {
    window.FileUploadQueue.readyForData(data);
}