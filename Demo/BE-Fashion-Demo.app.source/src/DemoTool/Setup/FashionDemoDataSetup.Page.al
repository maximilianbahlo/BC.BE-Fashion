namespace BeTerna.Fashion.Demo.Tool;

page 5594404 "Fashion Demo Data Setup"
{
    PageType = Card;
    SourceTable = "Fashion Demo Data Setup";
    UsageCategory = None;
    ApplicationArea = All;
    Extensible = true;
    Permissions =
        tabledata "Fashion Demo Data Setup" = RIMD;

    layout
    {
        area(Content)
        {
            group(General)
            {
                field(PK; Rec.PK)
                {
                    Visible = false;
                }
                field("Data Creation Type"; Rec."Data Creation Type")
                {
                }
                field("Country/Region Code"; Rec."Country/Region Code")
                {
                    Editable = false;
                }
                field("Currency Code"; Rec."Currency Code")
                {
                }
            }
        }
    }
    trigger OnOpenPage()
    var
    begin
        if not Rec.Get() then begin
            Rec.Init();
            Rec.Insert(true);
        end;
    end;
}