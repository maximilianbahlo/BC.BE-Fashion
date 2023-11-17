/// <summary>
/// [admeas]
/// Modules: 
/// </summary>
page 5138700 "BET FN Admeasurement Scale Lt"
{
    // BEDAV DAN 28.02.2017 Attachment Preview Part eingefügt
    // beterna FD 21.06.17  - #859 Umstellung Primärschlüssel

    ApplicationArea = All;
    UsageCategory = Lists;
    Caption = 'Admeasurement Scale List';
    CardPageId = "BET FN Admeasurement Scale";
    Editable = false;
    PageType = List;
    SourceTable = "BET FN Admeasurement Scale";

    layout
    {
        area(Content)
        {
            repeater(Control1117300000)
            {
                ShowCaption = false;
                field("No."; Rec."No.")
                {
                    ToolTip = 'Specifies the No.';
                }
                field("Item No."; Rec."Item No.")
                {
                    ToolTip = 'Specifies the Item No.';
                }
                field("Size Run"; Rec."Size Run")
                {
                    ToolTip = 'Specifies the Size Run.';
                }
                field(Description; Rec.Description)
                {
                    ToolTip = 'Specifies the Description.';
                }
                field("Version No."; Rec."Version No.")
                {
                    ToolTip = 'Specifies the Version No.';
                }
                field("Active Version"; Rec."Active Version")
                {
                    ToolTip = 'Specifies the Active Version.';
                }
            }
        }
        area(FactBoxes)
        {
            part(Control5079200; "BET FN Fashion Doc Prevw Part")
            {
                SubPageLink = "Source Table" = const(5138689),
                              "Source SystemId" = field(SystemId),
                              "Default Picture" = const(true);
            }
            systempart(Control1900383207; Links)
            {
                Visible = false;
            }
            systempart(Control1905767507; Notes)
            {
            }
        }
    }

    actions
    {
        area(Processing)
        {
            action(BETFNExtDocs)
            {
                Caption = 'External Documents';
                ToolTip = 'Open the list of attached external documents.';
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

                actionref(BETFNExtDocs_Promoted; BETFNExtDocs)
                {
                }
            }
        }
    }
}

