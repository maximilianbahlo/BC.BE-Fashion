/**
 * Creates the TextEditor.
 * @param {object} configuration The TextEditor settings.
 */
function Create(configuration) {
    let controlAddIn = document.getElementById("controlAddIn");
    controlAddIn.classList.add("fontstack-normal");
    controlAddIn.innerHTML = "";
    let div = document.createElement('div');
    let guid = createGuid();
    div.id = 'texteditor-' + guid;
    div.className = 'texteditor';
    controlAddIn.append(div);

    editor = $('#texteditor-' + guid);
    let returnHTML = true;
    let pastePlainText = true;
    let language = 'de';
    let toolbar = [
        ['viewHTML'],
        ['undo', 'redo'],
        ['formatting', 'fontfamily'],
        ['strong', 'em', 'del'],
        ['superscript', 'subscript'],
        ['foreColor', 'backColor', 'removeformat'],
        ['justifyLeft', 'justifyCenter', 'justifyRight', 'justifyFull'],
        ['unorderedList', 'orderedList'],
        ['indent', 'outdent'],
        ['lineheight', 'horizontalRule'],
        ['insertImage', 'base64', 'link'],
        ['save']
    ];
    let autosave = 0;
    let editable = true;
    let plugins = {
        fontsize: {
            sizeList: [
                '8px',
                '9px',
                '10px',
                '11px',
                '12px',
                '14px',
                '18px',
                '24px',
                '36px'
            ]
        },
        colors: {
            colorList: [
                "ff0000",
                "ffffff", "000000", "eeece1", "1f497d", "4f81bd", "c0504d", "9bbb59", "8064a2", "4bacc6", "f79646", "ffff00",
                "f2f2f2", "7f7f7f", "ddd9c3", "c6d9f0", "dbe5f1", "f2dcdb", "ebf1dd", "e5e0ec", "dbeef3", "fdeada", "fff2ca",
                "d8d8d8", "595959", "c4bd97", "8db3e2", "b8cce4", "e5b9b7", "d7e3bc", "ccc1d9", "b7dde8", "fbd5b5", "ffe694",
                "bfbfbf", "3f3f3f", "938953", "548dd4", "95b3d7", "d99694", "c3d69b", "b2a2c7", "b7dde8", "fac08f", "f2c314",
                "a5a5a5", "262626", "494429", "17365d", "366092", "953734", "76923c", "5f497a", "92cddc", "e36c09", "c09100",
                "7f7f7f", "0c0c0c", "1d1b10", "0f243e", "244061", "632423", "4f6128", "3f3151", "31859b", "974806", "7f6000"
            ]
        }
    };

    if (configuration.allowTagsFromPaste) {
        plugins.allowTagsFromPaste = {
            allowedTags: [configuration.allowTagsFromPaste]
        }
    }
    if (configuration.autosave) {
        autosave = configuration.autosave;
    }
    if (configuration.editable) {
        editable = configuration.editable;
    }
    if (configuration.language) {
        language = configuration.language;
    }
    if (configuration.pastePlainText) {
        pastePlainText = configuration.pastePlainText;
    }
    if (configuration.returnHTML) {
        returnHTML = configuration.returnHTML;
    }
    if (configuration.toolbar) {
        toolbar = configuration.toolbar;
    }

    editor.trumbowyg({
        lang: language,
        hideButtonTexts: false,
        removeformatPasted: pastePlainText,
        btnsDef: {
            save: {
                fn: () => {
                    Microsoft.Dynamics.NAV.InvokeExtensibilityMethod("OnValidate", [
                        returnHTML ? editor.trumbowyg('html') : removeTags(editor.trumbowyg('html'))
                    ]);
                },
                title: 'Speichern',
                class: 'trumbowyg-save-button',
                hasIcon: false,
                text: 'Speichern'
            }
        },
        btns: toolbar,
        plugins: plugins
    });

    if (editable) {
        editor.trumbowyg('enable');
    } else {
        editor.trumbowyg('disable');
    }

    let editorContent = editor.trumbowyg('html');

    editor.trumbowyg().off("tbwchange");
    if (autosave >= 500) {
        editor.trumbowyg().on("tbwchange", delay((e) => {
            let changedContent = editor.trumbowyg('html');
            if (editorContent != changedContent) {
                editorContent = changedContent;
                Microsoft.Dynamics.NAV.InvokeExtensibilityMethod('OnValidate', [
                    returnHTML ? changedContent : removeTags(changedContent)
                ]);
            }
        }, autosave));
    }
}

/**
 * Disables the TextEditor.
 */
function Disable() {
    editor.trumbowyg('disable');
}

/**
 * Enables the TextEditor.
 */
function Enable() {
    editor.trumbowyg('enable');
}

/**
 * Sets the text of the TextEditor.
 * @param {string} text The text of the TextEditor.
 */
function Text(text) {
    if (text !== "") {
        editor.trumbowyg('html', text);
    } else {
        editor.trumbowyg('empty');
    }
}