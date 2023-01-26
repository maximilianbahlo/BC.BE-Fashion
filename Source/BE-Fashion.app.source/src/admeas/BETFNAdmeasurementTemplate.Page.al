/// <summary>
/// [admeas]
/// Modules: 
/// </summary>
page 5138702 "BET FN Admeasurement Template"
{
    // BEDAV DAN 15.04.2014 Anpassung für [fashion-documents]
    // BEDAV DAN 28.02.2017 Attachment Preview Part eingefügt

    ApplicationArea = All;
    UsageCategory = Lists;
    Caption = 'Admeasurement Template';
    PageType = ListPlus;
    SourceTable = "BET FN Admeasurement Template";

    layout
    {
        area(content)
        {
            group(General)
            {
                Caption = 'General';
                field("Template Name"; Rec."Template Name")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Template Name.';
                    Importance = Promoted;
                }
                field(Description; Rec.Description)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Description.';
                    Importance = Promoted;
                }
                field("Gradin Size Run"; Rec."Gradin Size Run")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Gradin Size Run.';
                    Importance = Promoted;
                }
                field("Gradin Reference Size"; Rec."Gradin Reference Size")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Gradin Reference Size.';
                }
            }
            part(Control1117300006; "BET FN Admeasurement Tmplt Ln")
            {
                ApplicationArea = All;
                SubPageLink = "Template Name" = FIELD("Template Name"),
                              "Line Type" = CONST(Admeasurement);
                SubPageView = SORTING("Template Name", "Line No.");
            }
        }
        area(factboxes)
        {
            part(Control5079201; "BET FN Fashion Doc Prevw Part")
            {
                ApplicationArea = All;
                SubPageLink = "Source Table" = const(5138697),
                            "Source SystemId" = field(SystemId),
                            "Default Picture" = const(true);
            }
            systempart(Control1900383207; Links)
            {
                ApplicationArea = All;
                Visible = false;
            }
            systempart(Control1905767507; Notes)
            {
                ApplicationArea = All;
                Visible = true;
            }
        }
    }

    actions
    {
        area(navigation)
        {
            action("&External Procedures")
            {
                ApplicationArea = All;
                Caption = '&External Procedures';
                Tooltip = '&External Procedures';
                Image = ExternalDocument;

                trigger OnAction()
                var
                    FashionDocumentMgt_LC: Codeunit "BET FN Fashion Document Mgt";
                    RecordRef_LRR: RecordRef;
                begin
                    RecordRef_LRR.GetTable(Rec);
                    FashionDocumentMgt_LC.EditDocuments(RecordRef_LRR);
                end;
            }
        }
        area(Promoted)
        {
            group(Category_Process)
            {
                Caption = 'Process';

                actionref("&External Procedures_Promoted"; "&External Procedures")
                {
                }
            }
        }
    }
}

