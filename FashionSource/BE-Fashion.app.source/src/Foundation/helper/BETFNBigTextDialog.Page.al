/// <summary>
/// [helper]
/// Modules: 
/// </summary>
page 5232592 "BET FN BigText Dialog"
{
    Caption = 'Text';
    PageType = Card;
    ApplicationArea = All;
    UsageCategory = None;
    LinksAllowed = false;
    PromotedActionCategories = 'New,Process,Report,Insert,Find Text';
    ShowFilter = false;
    Extensible = true;

    layout
    {
        area(Content)
        {
            group(Text)
            {
                ShowCaption = false;
                field(BigTextFieldCtrl; BigTextField_G)
                {
                    Caption = 'Text';
                    ShowCaption = true;
                    ToolTip = 'Specifies the Text.';
                    ExtendedDatatype = RichContent;
                    MultiLine = true;
                }
            }
        }
    }

    actions
    {
    }

    trigger OnInit()
    begin
        Clear(BigTextField_G);
    end;

    var
        BigTextField_G: BigText;

    procedure GetBigText(var BigText_P: BigText)
    var
        PlainText: Text;
    begin
        PlainText := GetPlainText();
        Clear(BigText_P);
        BigText_P.AddText(PlainText);
    end;

    procedure GetBigTextLines(var CommentLine_PTT: Record "Comment Line" temporary)
    var
        TypeHelper: Codeunit "Type Helper";
        PlainText: Text;
        CRLF: Text;
        CR: Char;
        LF: Char;
        PlainTextLength: Integer;
        Index: Integer;
        LineBreakPosition: Integer;
        LineLength: Integer;
        LineStart: Integer;
        SegmentLength: Integer;
        SegmentIndex: Integer;
        LineNo: Integer;
        Comment: Text[80];
        LastWasLineBreak: Boolean;
    begin
        CommentLine_PTT.Reset();
        CommentLine_PTT.DeleteAll();

        CRLF := TypeHelper.CRLFSeparator();
        CR := CRLF[1];
        LF := CRLF[2];
        PlainText := GetPlainText();
        PlainTextLength := StrLen(PlainText);
        Index := 1;
        while Index <= PlainTextLength do begin
            LineBreakPosition := Index;
            while (LineBreakPosition <= PlainTextLength) and
                (PlainText[LineBreakPosition] <> CR) and
                (PlainText[LineBreakPosition] <> LF) do
                LineBreakPosition += 1;

            LineLength := LineBreakPosition - Index;

            if LineLength = 0 then
                InsertCommentLine(CommentLine_PTT, LineNo, '')
            else begin
                LineStart := Index;
                while LineLength > 0 do begin
                    SegmentLength := LineLength;
                    if SegmentLength > MaxStrLen(CommentLine_PTT.Comment) then
                        SegmentLength := MaxStrLen(CommentLine_PTT.Comment);
                    Clear(Comment);
                    SegmentIndex := 0;
                    while SegmentIndex < SegmentLength do begin
                        Comment += Format(PlainText[LineStart + SegmentIndex]);
                        SegmentIndex += 1;
                    end;
                    InsertCommentLine(CommentLine_PTT, LineNo, Comment);
                    LineStart += SegmentLength;
                    LineLength -= SegmentLength;
                end;
            end;

            if LineBreakPosition > PlainTextLength then begin
                Index := PlainTextLength + 1;
                LastWasLineBreak := false;
            end else begin
                Index := LineBreakPosition + 1;
                if (PlainText[LineBreakPosition] = CR) and
                    (Index <= PlainTextLength) and
                    (PlainText[Index] = LF) then
                    Index += 1;
                LastWasLineBreak := Index > PlainTextLength;
            end;
        end;
        if LastWasLineBreak then
            InsertCommentLine(CommentLine_PTT, LineNo, '');
    end;

    procedure AddBigText(BigText_P: BigText)
    var
        PlainText: Text;
    begin
        BigText_P.GetSubText(PlainText, 1);
        BigTextField_G.AddText(ConvertPlainTextToHtml(PlainText));
    end;

    procedure AddBigTextLines(var CommentLine_PTT: Record "Comment Line" temporary)
    var
        TypeHelper: Codeunit "Type Helper";
        PlainBigText: BigText;
        HasLine: Boolean;
    begin
        if CommentLine_PTT.FindSet() then begin
            repeat
                if HasLine then
                    PlainBigText.AddText(TypeHelper.CRLFSeparator());
                PlainBigText.AddText(CommentLine_PTT.Comment);
                HasLine := true;
            until CommentLine_PTT.Next() = 0;

            Clear(BigTextField_G);
            AddBigText(PlainBigText);
        end;
    end;

    local procedure GetPlainText(): Text
    var
        TypeHelper: Codeunit "Type Helper";
        HtmlText: Text;
        PlainText: Text;
    begin
        if BigTextField_G.Length() = 0 then
            exit('');

        BigTextField_G.GetSubText(HtmlText, 1);
        PlainText := ConvertHtmlToPlainText(HtmlText);
        exit(TypeHelper.HtmlDecode(PlainText));
    end;

    local procedure ConvertHtmlToPlainText(HtmlText: Text): Text
    var
        TypeHelper: Codeunit "Type Helper";
        PlainTextBuilder: TextBuilder;
        PlainText: Text;
        TagContent: Text;
        TagName: Text;
        CRLF: Text;
        HtmlLength: Integer;
        Index: Integer;
        TagEndPosition: Integer;
        SpacePosition: Integer;
        CR: Char;
        LF: Char;
        LastCharacter: Char;
        IsClosingTag: Boolean;
        InParagraph: Boolean;
        ParagraphHasText: Boolean;
        LastParagraphWasEmpty: Boolean;
        LastWasBlockBreak: Boolean;
    begin
        CRLF := TypeHelper.CRLFSeparator();
        CR := CRLF[1];
        LF := CRLF[2];
        HtmlLength := StrLen(HtmlText);
        Index := 1;
        while Index <= HtmlLength do
            if HtmlText[Index] <> '<' then begin
                PlainTextBuilder.Append(Format(HtmlText[Index]));
                LastCharacter := HtmlText[Index];
                if InParagraph then
                    ParagraphHasText := true;
                LastWasBlockBreak := false;
                Index += 1;
            end else begin
                TagEndPosition := Index + 1;
                while (TagEndPosition <= HtmlLength) and (HtmlText[TagEndPosition] <> '>') do
                    TagEndPosition += 1;

                if TagEndPosition > HtmlLength then begin
                    PlainTextBuilder.Append(CopyStr(HtmlText, Index, HtmlLength - Index + 1));
                    if InParagraph then
                        ParagraphHasText := true;
                    LastWasBlockBreak := false;
                    Index := HtmlLength + 1;
                end else begin
                    TagContent := CopyStr(HtmlText, Index + 1, TagEndPosition - Index - 1);
                    TagName := LowerCase(DelChr(TagContent, '>', ' '));
                    IsClosingTag := CopyStr(TagName, 1, 1) = '/';
                    if IsClosingTag then
                        TagName := CopyStr(TagName, 2);

                    SpacePosition := StrPos(TagName, ' ');
                    if SpacePosition > 0 then
                        TagName := CopyStr(TagName, 1, SpacePosition - 1);
                    if StrLen(TagName) > 0 then
                        if CopyStr(TagName, StrLen(TagName), 1) = '/' then
                            TagName := CopyStr(TagName, 1, StrLen(TagName) - 1);

                    if not IsKnownHtmlTag(TagName) then begin
                        PlainTextBuilder.Append(CopyStr(HtmlText, Index, TagEndPosition - Index + 1));
                        if InParagraph then
                            ParagraphHasText := true;
                        LastCharacter := '>';
                        LastWasBlockBreak := false;
                        Index := TagEndPosition + 1;
                    end else begin
                        if (TagName = 'p') and not IsClosingTag then begin
                            InParagraph := true;
                            ParagraphHasText := false;
                            LastParagraphWasEmpty := false;
                        end;
                        if (TagName = 'p') and IsClosingTag then begin
                            InParagraph := false;
                            LastParagraphWasEmpty := not ParagraphHasText;
                        end;

                        if TagName = 'br' then begin
                            PlainTextBuilder.Append(CRLF);
                            LastCharacter := LF;
                            LastWasBlockBreak := false;
                        end else
                            if IsClosingTag and IsHtmlBlockTag(TagName) and (PlainTextBuilder.Length() <> 0) then
                                if (LastCharacter <> LF) and (LastCharacter <> CR) then begin
                                    PlainTextBuilder.Append(CRLF);
                                    LastCharacter := LF;
                                    LastWasBlockBreak := true;
                                end;
                        Index := TagEndPosition + 1;
                    end;
                end;
            end;

        PlainText := PlainTextBuilder.ToText();
        if LastWasBlockBreak then
            PlainText := CopyStr(PlainText, 1, StrLen(PlainText) - StrLen(CRLF));
        if LastParagraphWasEmpty and (StrLen(PlainText) >= StrLen(CRLF)) then
            if CopyStr(PlainText, StrLen(PlainText) - StrLen(CRLF) + 1, StrLen(CRLF)) = CRLF then
                PlainText := CopyStr(PlainText, 1, StrLen(PlainText) - StrLen(CRLF));
        exit(PlainText);
    end;

    local procedure ConvertPlainTextToHtml(PlainText: Text): Text
    var
        TypeHelper: Codeunit "Type Helper";
        HtmlTextBuilder: TextBuilder;
        HtmlText: Text;
        TextLine: Text;
        CRLF: Text;
        CR: Char;
        LF: Char;
        PlainTextLength: Integer;
        Index: Integer;
        LineBreakPosition: Integer;
        LineLength: Integer;
        LastWasLineBreak: Boolean;
    begin
        if PlainText = '' then
            exit('');

        CRLF := TypeHelper.CRLFSeparator();
        CR := CRLF[1];
        LF := CRLF[2];
        PlainTextLength := StrLen(PlainText);
        Index := 1;
        while Index <= PlainTextLength do begin
            LineBreakPosition := Index;
            while (LineBreakPosition <= PlainTextLength) and
                (PlainText[LineBreakPosition] <> CR) and
                (PlainText[LineBreakPosition] <> LF) do
                LineBreakPosition += 1;

            LineLength := LineBreakPosition - Index;

            if LineLength = 0 then
                HtmlTextBuilder.Append('<p><br></p>')
            else begin
                TextLine := CopyStr(PlainText, Index, LineLength);
                TextLine := TypeHelper.HtmlEncode(TextLine);
                HtmlTextBuilder.Append('<p>');
                HtmlTextBuilder.Append(TextLine);
                HtmlTextBuilder.Append('</p>');
            end;

            if LineBreakPosition > PlainTextLength then begin
                Index := PlainTextLength + 1;
                LastWasLineBreak := false;
            end else begin
                Index := LineBreakPosition + 1;
                if (PlainText[LineBreakPosition] = CR) and
                    (Index <= PlainTextLength) and
                    (PlainText[Index] = LF) then
                    Index += 1;
                LastWasLineBreak := Index > PlainTextLength;
            end;
        end;

        if LastWasLineBreak then
            HtmlTextBuilder.Append('<p><br></p>');
        HtmlText := HtmlTextBuilder.ToText();
        exit(HtmlText);
    end;

    local procedure IsKnownHtmlTag(TagName: Text): Boolean
    begin
        case TagName of
            'html', 'head', 'body', 'p', 'br', 'div', 'span', 'strong', 'b', 'em', 'i', 'u', 's', 'strike',
            'ul', 'ol', 'li', 'blockquote', 'pre', 'code', 'h1', 'h2', 'h3', 'h4', 'h5', 'h6', 'hr',
            'font', 'a', 'meta', 'title', 'style', 'script', 'table', 'tbody', 'thead', 'tfoot', 'tr',
            'td', 'th', 'img', '!doctype', '!--':
                exit(true);
        end;
        exit(false);
    end;

    local procedure IsHtmlBlockTag(TagName: Text): Boolean
    begin
        case TagName of
            'p', 'div', 'li', 'blockquote', 'pre', 'h1', 'h2', 'h3', 'h4', 'h5', 'h6':
                exit(true);
        end;
        exit(false);
    end;

    local procedure InsertCommentLine(var CommentLine_PTT: Record "Comment Line" temporary; var LineNo: Integer; CommentParam: Text[80])
    begin
        LineNo += 1;
        CommentLine_PTT.Init();
        CommentLine_PTT."Line No." := LineNo;
        CommentLine_PTT.Comment := CommentParam;
        CommentLine_PTT.Insert();
    end;
}
