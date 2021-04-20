class FileUpload {
    data;
    file;
    length;
    name;
    totalLength;

    constructor(file) {
        this.data = null;
        this.file = file;
        this.length = 0;
        this.name = file.name;
        this.totalLength = 0;
    }

    getName() {
        return this.name;
    }

    getLength() {
        return this.length;
    }

    setLength(length) {
        this.length = length;
    }

    getTotalLength() {
        return this.totalLength;
    }

    getFile() {
        return this.file;
    }

    getData() {
        return this.data;
    }

    setData(data) {
        this.data = data;
    }
}