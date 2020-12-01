/**
 * Plays a sound.
 * @param {AudioType} audioType The AudioType to play.
 */
function Play(audioType) {
    var audio = document.createElement("audio");
    var audioSrc = "";

    switch (audioType) {
        case AudioType.Error:
            audioSrc = getErrorSound();
            break;
        case AudioType.ErrorScan:
            audioSrc = getErrorScanSound();
            break;
        case AudioType.Hint:
            audioSrc = getHintSound();
            break;
        case AudioType.Success:
            audioSrc = getSuccessSound();
            break;
    }
    audio.src = audioSrc;
    audio.play();
}