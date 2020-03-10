page 5232630 "Document Commission Lines"
{
    // BEDAV SF 04.05.15 manuell Prov Zeilen
    // BEDAV DP 30.05.16 manuelle Prov. Felder nicht editierbar (erstellt von etc.)

    Caption = 'Document Commission Lines';
    PageType = List;
    SourceTable = "Document Commission Line";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Agent No."; "Agent No.")
                {
                    Editable = false;
                }
                field("Agent Name"; "Agent Name")
                {
                }
                field("Main Agent"; "Main Agent")
                {
                }
                field("Commission Code"; "Commission Code")
                {
                    Editable = Editable_G;
                }
                field("Commission %"; "Commission %")
                {
                    Editable = Editable_G;
                }
                field("Calculated Commission %"; "Calculated Commission %")
                {
                    Editable = false;
                }
                field("Manual Commission"; "Manual Commission")
                {
                    Editable = false;
                }
                field("Original Commission %"; "Original Commission %")
                {
                    Editable = Editable_G;
                }
                field("Original Commission Code"; "Original Commission Code")
                {
                    Editable = false;
                }
                field("Changed by"; "Changed by")
                {
                    Editable = false;
                }
                field("Changing Date"; "Changing Date")
                {
                    Editable = false;
                }
                field(Amount; Amount)
                {
                    Editable = false;
                }
                field("Amount Including VAT"; "Amount Including VAT")
                {
                    Editable = false;
                }
                field("Discount Amount"; "Discount Amount")
                {
                    Editable = false;
                }
                field("Base Amount"; "Base Amount")
                {
                    Editable = false;
                }
                field("Commission Amount"; "Commission Amount")
                {
                    Editable = false;
                }
                field("Currency Code"; "Currency Code")
                {
                    Editable = false;
                }
                field("Posting Date"; "Posting Date")
                {
                    Editable = false;
                }
                field("Manually Created Line"; "Manually Created Line")
                {
                    Editable = false;
                }
                field("Manually Created Line by"; "Manually Created Line by")
                {
                    Editable = false;
                }
                field("Manually Created Line at"; "Manually Created Line at")
                {
                    Editable = false;
                }
            }
        }
        area(factboxes)
        {
            systempart(Control5079208; Links)
            {
                Visible = false;
            }
            systempart(Control5079207; Notes)
            {
            }
        }
    }

    actions
    {
        area(processing)
        {
            action("Manually Create Line")
            {
                Caption = 'Manually Create Line';
                Image = CreateDocument;
                Promoted = true;

                trigger OnAction()
                var
                    CommissionMgt_LC: Codeunit "Commission Mgt.";
                begin
                    //BEDAV SF 04.05.15
                    Clear(CommissionMgt_LC);
                    CommissionMgt_LC.CreateManuallyDocumentCommissionLine(Rec);
                end;
            }
        }
    }

    trigger OnAfterGetRecord()
    begin
        Editable_G := Status = Status::Open;
    end;

    var
        Editable_G: Boolean;
}

