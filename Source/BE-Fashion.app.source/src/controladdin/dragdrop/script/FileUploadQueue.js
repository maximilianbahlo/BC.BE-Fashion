class FileUploadQueue {
    constructor() {
        this.currentData = null;
        this.items = new Array();
        this.uploadInProgress = false;
        this.itemCount = 0;
        this.elementId = "XpansionFramework";
        this.FileUploadState = {
            Begin: 0,
            Done: 1,
            Error: 2,
            InProgress: 3,
            Success: 4,
            Unknown: 5
        };
        this.FileUploadEventType = {
            Filename: "filename",
            Progress: "progress",
            Status: "status"
        };
        this.maxTransmissionRate = 26214400;
    }

    indexOfName(name) {
        var pos = -1;

        this.items.forEach((u,i) => {
            if(u.getName() === name) {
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
        var index = this.indexOfName(name);

        if (index >= 0) {
            return this.items[index];
        }
    }

    removeUpload(name) {
        var index = this.indexOfName(name);

        if (index >= 0) {
            this.items.splice(index, 1);
        }
    }

    push(upload) {
        this.items.push(upload);
        this.itemCount++;
    };

    setID(id) {
        this.elementId = id;
    }

    startSendData() {
        if (this.items.length > 0) {
            this.uploadInProgress = true;
            let upload = this.items[0];

            this.dispatchEvent({
                state: this.FileUploadState.InProgress,
                text: upload.getName(),
                type: this.FileUploadEventType.Filename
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
                }

                if (Microsoft) {
                    Microsoft.Dynamics.NAV.InvokeExtensibilityMethod('OnFileDropBegin', [reader.upload.name]);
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
            Microsoft.Dynamics.NAV.InvokeExtensibilityMethod('OnFileDrop', [this.currentData]);
        } else {
            Microsoft.Dynamics.NAV.InvokeExtensibilityMethod('OnFileDropEnd', []);
            this.startSendData();
        }
    };

    readyForData(name) {
        let upload = this.findUpload(name);

        if (upload != null) {
            if (upload.getLength() > 0) {
                let currentLength = (upload.getLength() > this.maxTransmissionRate) ? this.maxTransmissionRate : upload.getLength();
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

                setTimeout(this.sendData(), 10);

                return;
            }
        }

        this.currentData = null;
        this.removeUpload(name);

        setTimeout(this.sendData(), 10);
    };

    dispatchEvent(FileUploadEventObject) {
        let fileuploadEvent = new CustomEvent("FileUploadEvent", { detail: FileUploadEventObject });
        window.dispatchEvent(fileuploadEvent);
    }
}