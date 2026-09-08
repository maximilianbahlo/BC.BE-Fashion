namespace BeTerna.Fashion.Purchasing.DispoNOSPlanning.Document;

page 5594137 "Dispo NOS Headers"
{
    AccessByPermission = tabledata "Dispo NOS Header" = r;
    ApplicationArea = All;
    Caption = 'Dispo NOS Headers';
    PageType = List;
    SourceTable = "Dispo NOS Header";
    UsageCategory = Lists;
    CardPageId = "Dispo NOS Header";
    Editable = false;
    SourceTableView = sorting("Item No. Filter", "Start Date");
    Extensible = true;

    layout
    {
        area(Content)
        {
            repeater(Group)
            {
                field("No."; Rec."No.")
                {
                    StyleExpr = Style;
                }
                field(Status; Rec.Status)
                {
                    StyleExpr = Style;
                }
                field("Item No. Filter"; Rec."Item No. Filter")
                {
                    StyleExpr = Style;
                }
                field(Description; Rec.Description)
                {
                }
                field("NOS Planning Type"; Rec."NOS Planning Type")
                {
                }
                field("Location Group"; Rec."Location Group")
                {
                    Visible = false;
                }
                field("NOS Period Type"; Rec."NOS Period Type")
                {
                    Visible = false;
                }
                field("Start Date"; Rec."Start Date")
                {
                }
                field("End Date"; Rec."End Date")
                {
                }
                field("Has Shortfall"; Rec."Has Shortfall")
                {
                    StyleExpr = ShortfallStyle;
                }
            }
        }
        area(FactBoxes)
        {
            systempart(MyNotes; MyNotes)
            {
            }
            systempart(RecordLinks; Links)
            {
            }
        }
    }

    trigger OnAfterGetRecord()
    begin
        SetStyle();
    end;

    var
        Style: Text;
        ShortfallStyle: Text;

    local procedure SetStyle()
    begin
        Style := Format(PageStyle::Standard);

        if Rec.Status = Rec.Status::Open then
            Style := Format(PageStyle::Strong);

        if Rec."Has Shortfall" then
            ShortfallStyle := Format(PageStyle::Unfavorable)
        else
            ShortfallStyle := Format(PageStyle::Favorable);
    end;
}
