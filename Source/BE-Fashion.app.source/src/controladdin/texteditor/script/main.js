var editor = null;

function delay(callback, ms) {
    let timer = 0;
    return function() {
        let context = this,
            args = arguments;
        clearTimeout(timer);
        timer = setTimeout(function() {
            callback.apply(context, args);
        }, ms || 0);
    }
}

function removeTags(html) {
    let tagBody = '(?:[^"\'>]|"[^"]*"|\'[^\']*\')*';
    let tagOrComment = new RegExp(
        '<(?:'
        // Comment body.
        +
        '!--(?:(?:-*[^->])*--+|-?)'
        // Special "raw text" elements whose content should be elided.
        +
        '|script\\b' + tagBody + '>[\\s\\S]*?</script\\s*' +
        '|style\\b' + tagBody + '>[\\s\\S]*?</style\\s*'
        // Regular name
        +
        '|/?[a-z]' +
        tagBody +
        ')>',
        'gi');
    let oldHtml;
    do {
        oldHtml = html;
        html = html.replace(tagOrComment, '');
    } while (html !== oldHtml);

    return html.replace(/</g, '&lt;');
}

function createGuid() {
    return 'xxxxxxxx-xxxx-4xxx-yxxx-xxxxxxxxxxxx'.replace(/[xy]/g, function(c) {
        var r = Math.random() * 16 | 0,
            v = c == 'x' ? r : (r & 0x3 | 0x8);
        return v.toString(16);
    });
}