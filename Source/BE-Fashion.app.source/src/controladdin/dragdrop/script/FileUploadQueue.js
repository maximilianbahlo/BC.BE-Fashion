class FileUploadQueue {
    constructor() {
        this.currentData = null;
        this.items = new Array();
        this.uploadInProgress = false;
        this.itemCount = 0;
        this.FileUploadState = {
            Begin: 0,
            Done: 1,
            Error: 2,
            InProgress: 3,
            Success: 4,
            Unknown: 5
        };
        this.FileUploadEventType = {
            Initialize: "initialize",
            Progress: "progress",
            Status: "status"
        };
        this.chunkSize = 26214400;
        this.transferTimeout = 10;
    }

    indexOfName(name) {
        let pos = -1;

        this.items.forEach((u, i) => {
            if (u.getName() === name) {
                pos = i;
                return;
            }
        });

        return pos;
    }

    isUploading() {
        return this.uploadInProgress;
    }

    findUpload(name) {
        let index = this.indexOfName(name);

        if (index >= 0) {
            return this.items[index];
        }
    }

    removeUpload(name) {
        let index = this.indexOfName(name);

        if (index >= 0) {
            this.items.splice(index, 1);
        }
    }

    push(upload) {
        this.items.push(upload);
        this.itemCount++;
    };


    startSendData() {
        if (this.items.length > 0) {
            this.uploadInProgress = true;
            let upload = this.items[0];

            this.dispatchEvent({
                state: this.FileUploadState.InProgress,
                text: upload.getName(),
                type: this.FileUploadEventType.Initialize
            });

            let reader = new FileReader();

            // Save file and upload reference for use in events
            reader.upload = upload;

            reader.addEventListener("abort", () => { alert('Error: File read cancelled'); });
            reader.addEventListener("loadend", (event) => {
                let data = event.target.result;

                if (data != null) {
                    reader.upload.data = data;
                    reader.upload.length = data.length;
                    reader.upload.totalLength = data.length;

                    if (reader.upload.file.size > 0) {
                        Microsoft.Dynamics.NAV.InvokeExtensibilityMethod('OnInitializeTransfer', [reader.upload.name]);
                    } else {
                        this.uploadInProgress = false;
                        this.dispatchEvent({
                            state: this.FileUploadState.Done,
                            text: "",
                            type: this.FileUploadEventType.Progress
                        });
                        alert('Error: Cannot upload an empty file');
                    }
                }
            });

            reader.addEventListener("load", () => {});

            reader.readAsDataURL(upload.getFile());
        } else {
            this.uploadInProgress = false;
            this.dispatchEvent({
                state: this.FileUploadState.Done,
                text: "",
                type: this.FileUploadEventType.Progress
            });
        }
    }

    sendData() {
        if (this.currentData != null) {
            Microsoft.Dynamics.NAV.InvokeExtensibilityMethod('OnTransfer', [this.currentData]);
        } else {
            Microsoft.Dynamics.NAV.InvokeExtensibilityMethod('OnFinalizeTransfer', []);
            this.startSendData();
        }
    };

    transfer(name) {
        let upload = this.findUpload(name);

        if (upload != null) {
            if (upload.getLength() > 0) {
                let currentLength = (upload.getLength() > this.chunkSize) ? this.chunkSize : upload.getLength();
                this.currentData = upload.getData().substr(0, currentLength);

                upload.setData((upload.getLength() > currentLength) ? upload.getData().substr(currentLength) : "");
                upload.setLength(upload.getLength() - currentLength);

                let percentUploaded = Math.round(((upload.getTotalLength() - upload.getLength()) / upload.getTotalLength()) * 100);
                this.dispatchEvent({
                    itemcount: this.itemCount,
                    itemlength: this.items.length,
                    percent: percentUploaded,
                    state: this.FileUploadState.InProgress,
                    type: this.FileUploadEventType.Progress,
                });

                setTimeout(this.sendData(), this.transferTimeout);

                return;
            }
        }

        this.currentData = null;
        this.removeUpload(name);

        setTimeout(this.sendData(), this.transferTimeout);
    };

    dispatchEvent(FileUploadEventObject) {
        let fileuploadEvent = new CustomEvent("FileUploadEvent", { detail: FileUploadEventObject });
        window.dispatchEvent(fileuploadEvent);
    }
}