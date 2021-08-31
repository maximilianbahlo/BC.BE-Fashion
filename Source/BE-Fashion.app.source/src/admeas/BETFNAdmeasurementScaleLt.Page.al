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
    CardPageID = "BET FN Admeasurement Scale";
    Editable = false;
    PageType = List;
    SourceTable = "BET FN Admeasurement Scale";

    layout
    {
        area(content)
        {
            repeater(Control1117300000)
            {
                ShowCaption = false;
                field("No."; Rec."No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the No.';
                }
                field("Item No."; Rec."Item No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Item No.';
                }
                field("Size Run"; Rec."Size Run")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Size Run.';
                }
                field(Description; Rec.Description)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Description.';
                }
                field("Version No."; Rec."Version No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Version No.';
                }
                field("Active Version"; Rec."Active Version")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Active Version.';
                }
            }
        }
        area(factboxes)
        {
            part(Control5079200; "BET FN Fashion Doc Prevw Part")
            {
                ApplicationArea = All;
                SubPageLink = "Source Table" = CONST(5138689),
                              "Source Field 1" = FIELD("Item No."),
                              "Source Field 2" = FIELD("Size Run"),
                              "Default Picture" = CONST(true);
                SubPageView = SORTING("Source Table", "Source Field 1", "Source Field 2", "Source Field 3", "Source Field 4");
            }
            systempart(Control1900383207; Links)
            {
                ApplicationArea = All;
                Visible = false;
            }
            systempart(Control1905767507; Notes)
            {
                ApplicationArea = All;
            }
        }
    }

    actions
    {
        area(processing)
        {
            action(ExtDocs)
            {
                ApplicationArea = All;
                Caption = 'External Documents';
                Tooltip = 'Open the list of attached external documents.';
                Image = ExternalDocument;
                Promoted = true;
                PromotedOnly = true;
                PromotedCategory = Process;

                trigger OnAction()
                var
                    FashionDocumentMgt_LC: Codeunit "BET FN Fashion Document Mgt";
                    RecordRef_LRR: RecordRef;
                begin
                    RecordRef_LRR.GetTable(Rec);
                    FashionDocumentMgt_LC.EditFashionDocuments(RecordRef_LRR);
                end;
            }
        }
    }
}

