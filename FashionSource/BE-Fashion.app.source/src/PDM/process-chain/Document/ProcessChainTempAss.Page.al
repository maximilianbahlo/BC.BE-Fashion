namespace BeTerna.PDM.ProcessChain.Document;
page 5407819 "BET FN Process Chain Temp Ass"
{
    ApplicationArea = All;
    Caption = 'Process Chain Hdr Tp As';
    PageType = ListPart;
    SourceTable = "Process Chain Hdr Tp As";
    AutoSplitKey = true;
    Extensible = true;

    layout
    {
        area(Content)
        {
            repeater(General)
            {
                field("Document No."; Rec."Document No.")
                {
                    Visible = false;
                }
                field("Line No."; Rec."Line No.")
                {
                    Visible = false;
                }
                field("Template Code"; Rec."Template Code")
                {
                    trigger OnValidate()
                    begin
                        Rec.CalcFields("Template Description");
                    end;
                }
                field(Sequence; Rec.Sequence)
                {
                }
                field("Template Description"; Rec."Template Description")
                {
                }
            }
        }
    }
}
