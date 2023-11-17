/// <summary>
/// [admeas]
/// Modules: 
/// </summary>
page 5138702 "BET FN Admeasurement Template"
{
    // BEDAV DAN 15.04.2014 Anpassung für [fashion-documents]
    // BEDAV DAN 28.02.2017 Attachment Preview Part eingefügt

    ApplicationArea = All;
    UsageCategory = None;
    Caption = 'Admeasurement Template';
    PageType = ListPlus;
    SourceTable = "BET FN Admeasurement Template";

    layout
    {
        area(Content)
        {
            group(General)
            {
                Caption = 'General';
                field("Template Name"; Rec."Template Name")
                {
                    ToolTip = 'Specifies the Template Name.';
                    Importance = Promoted;
                }
                field(Description; Rec.Description)
                {
                    ToolTip = 'Specifies the Description.';
                    Importance = Promoted;
                }
                field("Gradin Size Run"; Rec."Gradin Size Run")
                {
                    ToolTip = 'Specifies the Gradin Size Run.';
                    Importance = Promoted;
                }
                field("Gradin Reference Size"; Rec."Gradin Reference Size")
                {
                    ToolTip = 'Specifies the Gradin Reference Size.';
                }
            }
            part(Control1117300006; "BET FN Admeasurement Tmplt Ln")
            {
                SubPageLink = "Template Name" = field("Template Name"),
                              "Line Type" = const(Admeasurement);
                SubPageView = sorting("Template Name", "Line No.");
            }
        }
        area(FactBoxes)
        {
            part(Control5079201; "BET FN Fashion Doc Prevw Part")
            {
                SubPageLink = "Source Table" = const(5138697),
                            "Source SystemId" = field(SystemId),
                            "Default Picture" = const(true);
            }
            systempart(Control1900383207; Links)
            {
                Visible = false;
            }
            systempart(Control1905767507; Notes)
            {
                Visible = true;
            }
        }
    }

    actions
    {
        area(Navigation)
        {
            action("&External Procedures")
            {
                Caption = 'External Procedures';
                ToolTip = 'External Procedures';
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

