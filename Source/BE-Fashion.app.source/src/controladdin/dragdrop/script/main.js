function handleDragDrop() {
    let droparea = document.querySelector('#droparea');
    let className = "hover";

    if (typeof window.FileReader === 'undefined') {
        updateStatus('Error');
    }

    window.FileUploadQueue = new FileUploadQueue();

    droparea.addEventListener("dragenter", e => {
        e.preventDefault();
        updateStatus(this.dropAreaHoverText());
        return false;
    });

    droparea.addEventListener("dragover", e => {
        if (!window.FileUploadQueue.isUploading()) {
            droparea.classList.add(className);
        } else {
            e.dataTransfer.dropEffect = "none";
            e.dataTransfer.effectAllowed = "none";
        }

        e.preventDefault();
        return false;
    });

    droparea.addEventListener("dragleave", () => {
        droparea.classList.remove(className);
        updateStatus(dropAreaText);
        return false;
    });

    droparea.addEventListener("dragend", () => {
        droparea.classList.remove(className);
        return false;
    });

    droparea.addEventListener("drop", e => {
        e.preventDefault();

        //TODO: check existing file upload
        if (window.FileUploadQueue && !window.FileUploadQueue.isUploading()) {
            window.FileUploadQueue = new FileUploadQueue();

            // Reset progress indicator on new file selection.
            updateProgress(window.FileUploadQueue.FileUploadState.Unknown, 0);

            let type = e.dataTransfer.types[0];

            // Currently only Text or Files (directory not fully supported yet)
            if (type === "Text" || type === "text/plain") {
                let content = e.dataTransfer.getData(type);
                alert(content);
            } else if (type === "Files") {
                let files = e.dataTransfer.files;

                for (let i = 0, file; file = files[i]; i++) {
                    window.FileUploadQueue.push(new FileUpload(file));
                }
            }

            if (!window.FileUploadQueue.isUploading()) {
                window.FileUploadQueue.startSendData();
            }
        } else {
            e.dataTransfer.dropEffect = "none";
            e.dataTransfer.effectAllowed = "none";
            droparea.classList.remove(className);
        }

        return false;
    });
    window.addEventListener("FileUploadEvent", (e) => {
        let text = e.detail.text;

        switch (e.detail.type) {
            case "initialize":
                {
                    updateFilename(text);
                    break;
                }
            case "progress":
                {
                    updateProgress(e.detail.state, e.detail.percent);
                    text += " (" + e.detail.percent + "%)";

                    if (e.detail.state === window.FileUploadQueue.FileUploadState.Done) {
                        text = dropAreaText;
                        droparea.classList.remove(className);
                        updateFilename('');
                    } else if (e.detail.state === window.FileUploadQueue.FileUploadState.InProgress) {
                        text = dropareaProgressText(e.detail.itemcount, e.detail.itemlength);
                    }

                    updateStatus(text);
                    break;
                }
            case "status":
                {
                    updateStatus(text);
                    break;
                }
        }
    });
}

function updateFilename(text) {
    let filename = document.querySelector(".droparea-file");
    filename.innerText = text;
}

function updateStatus(text) {
    let status = document.querySelector(".droparea-text");
    status.innerText = text;
}

function updateProgress(state, percent) {
    var className = "";

    switch (state) {
        case window.FileUploadQueue.FileUploadState.Error:
            {
                className = "bgcolor-attention";
                break;
            }
        case window.FileUploadQueue.FileUploadState.InProgress:
            {
                className = "loading";
                break;
            }
        case window.FileUploadQueue.FileUploadState.Success:
            {
                className = "bgcolor-favorable";
                break;
            }
        case window.FileUploadQueue.FileUploadState.Unknown:
            {
                className = "bgcolor-subordinate";
                break;
            }
    }

    document.getElementById("progressbar").className = className;

    var progress = document.querySelector(".percent");
    if (percent >= 0) {
        progress.style.width = percent + "%";
        progress.textContent = percent + "%";
    }
}

function dropareaProgressText(itemCount, itemLength) {
    if (language === "de" || language === "de-DE") {
        return "Lade Datei " + ((itemCount - itemLength) + 1) + " von " + itemCount + " hoch";
    } else {
        return "Uploading file " + ((itemCount - itemLength) + 1) + " of " + itemCount;
    }
}

function dropAreaHoverText(placeholder) {
    if (placeholder === undefined) placeholder = "";
    if (language === "de" || language === "de-DE") {
        return "Fallen lassen, um die " + placeholder + " ausgewählten Dateien hochzuladen"
    } else {
        return "Drop to upload " + placeholder + " selected files";
    }
}