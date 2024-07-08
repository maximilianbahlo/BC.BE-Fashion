/// <summary>
/// [helper]
/// Modules: 
/// </summary>
page 5232592 "BET FN BigText Dialog"
{
    // beterna KWE 09.04.19 - Code-Isolierung: Globale Variable DotNetSpeechFunctions entfernt
    // beterna KWE 10.04.19 - Code-Isolierung: NavIcon Referenzen entfernt
    // beterna KWE 06.06.19 - Code-Isolierung: WsTextTranslation entfernt
    // beterna KWE 11.07.19 - .NET Funktionalitäten entfernt (geringerer Funktionsumfang bis AL-Konvertierung)

    ApplicationArea = All;
    UsageCategory = None;
    LinksAllowed = false;
    PromotedActionCategories = 'New,Process,Report,Insert,Find Text';
    ShowFilter = false;

    layout
    {
        area(Content)
        {
            field(BigTextFieldCtrl; BigTextField_G)
            {
                Caption = 'Text';
                ToolTip = 'Specifies the Text.';
                MultiLine = true;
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
    begin
        BigText_P := BigTextField_G;
    end;

    procedure GetBigTextLines(var CommentLine_PTT: Record "Comment Line" temporary)
    var
        BigText_L: BigText;
        CR_L: Char;
        LF_L: Char;
        NextLineStartPos_L: Integer;
        Comment: Text;
    begin
        CommentLine_PTT.Reset();
        CommentLine_PTT.DeleteAll();
        CommentLine_PTT."Line No." := 0;

        CR_L := 13;
        LF_L := 10;
        // if MaxLineLength_G = 0 then
        //  MaxLineLength_G := MaxStrLen(CommentLine_PTT.Comment);

        BigText_L := BigTextField_G;
        while BigText_L.Length() > 0 do begin
            CommentLine_PTT.Init();
            if CommentLine_PTT.FindLast() then;
            CommentLine_PTT."Line No." := CommentLine_PTT."Line No." + 1;

            NextLineStartPos_L := BigText_L.TextPos(Format(CR_L));
            if NextLineStartPos_L = 0 then
                NextLineStartPos_L := BigText_L.TextPos(Format(LF_L));

            //  if NextLineStartPos_L > (MaxLineLength_G+1) then
            //    NextLineStartPos_L := MaxLineLength_G + 1 ;

            Comment := CommentLine_PTT.Comment;
            if NextLineStartPos_L = 0 then
                BigText_L.GetSubText(Comment, 1)
            else
                BigText_L.GetSubText(Comment, 1, NextLineStartPos_L - 1);
            CommentLine_PTT.Comment := CopyStr(Comment, 1, MaxStrLen(CommentLine_PTT.Comment));
            CommentLine_PTT.Insert();

            if NextLineStartPos_L > 0 then begin
                if (NextLineStartPos_L = BigText_L.TextPos(Format(CR_L))) then
                    NextLineStartPos_L := NextLineStartPos_L + 1;
                if (NextLineStartPos_L = BigText_L.TextPos(Format(LF_L))) then
                    NextLineStartPos_L := NextLineStartPos_L + 1;
                BigText_L.GetSubText(BigText_L, NextLineStartPos_L);
            end else
                Clear(BigText_L);
        end;
        if NextLineStartPos_L > 0 then begin //evtl. Noch unbehandeltes (CR)LF am Ende des Textes
            CommentLine_PTT.Init();
            if CommentLine_PTT.FindLast() then;
            CommentLine_PTT."Line No." := CommentLine_PTT."Line No." + 1;
            CommentLine_PTT.Comment := '';
            CommentLine_PTT.Insert();
        end;
    end;

    procedure AddBigText(BigText_P: BigText)
    begin
        BigTextField_G.AddText(BigText_P);
    end;

    procedure AddBigTextLines(var CommentLine_PTT: Record "Comment Line" temporary)
    var
        CR_L: Char;
        LF_L: Char;
    begin
        if CommentLine_PTT.FindSet() then begin
            CR_L := 13;
            LF_L := 10;
            Clear(BigTextField_G);
            BigTextField_G.AddText(CommentLine_PTT.Comment);
            if CommentLine_PTT.Find('>') then
                repeat
                    BigTextField_G.AddText(Format(CR_L) + Format(LF_L) + CommentLine_PTT.Comment);
                until CommentLine_PTT.Next() = 0;
        end;
    end;
}

