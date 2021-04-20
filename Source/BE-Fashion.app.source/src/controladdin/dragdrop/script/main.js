function handleDragDrop() {
    let droparea = document.querySelector('#droparea');
    let className = "hover";

    if (typeof window.FileReader === 'undefined') {
        UpdateStatus('Error');
    }

    console.log("test");
    window.FileUploadQueue = new FileUploadQueue();
    window.FileUploadQueue.setID(this.elementId);

    droparea.addEventListener("dragenter", e => {
        e.preventDefault();
        UpdateStatus(this.dropAreaHoverText());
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
        UpdateStatus(dropAreaText);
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
            UpdateProgress(window.FileUploadQueue.FileUploadState.Unknown, 0);

            let type = e.dataTransfer.types[0];
            //this.fileUploadQueue = new FileUploadQueue();
            //this.fileUploadQueue.setID(this.xElementID);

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
            case "progress":
                {
                    UpdateProgress(e.detail.state, e.detail.percent);
                    text += " (" + e.detail.percent + "%)";

                    if (e.detail.state === window.FileUploadQueue.FileUploadState.Done) {
                        text = dropAreaText;
                        droparea.classList.remove(className);
                        UpdateFilename('');
                    } else if (e.detail.state === window.FileUploadQueue.FileUploadState.InProgress) {
                        text = dropareaProgressText(e.detail.itemcount, e.detail.itemlength);
                    }

                    UpdateStatus(text);
                    break;
                }
            case "status":
                {
                    UpdateStatus(text);
                    break;
                }
            case "filename":
                {
                    UpdateFilename(e.detail.text);
                    break;
                }
        }
    });
}

function UpdateFilename(text) {
    let filename = document.querySelector(".droparea-file");
    filename.innerText = text;
}

function UpdateStatus(text) {
    let status = document.querySelector(".droparea-text");
    status.innerText = text;
}

function UpdateProgress(state, percent) {
    var className = "";

    switch (state) {
        case window.FileUploadQueue.FileUploadState.Error:
            {
                className = "color-fill-alert";
                break;
            }
        case window.FileUploadQueue.FileUploadState.InProgress:
            {
                className = "color-fill-accent-vivid-low loading";
                break;
            }
        case window.FileUploadQueue.FileUploadState.Success:
            {
                className = "color-fill-accent-vivid-high";
                break;
            }
        case window.FileUploadQueue.FileUploadState.Unknown:
            {
                className = "color-fill-neutral-low";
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