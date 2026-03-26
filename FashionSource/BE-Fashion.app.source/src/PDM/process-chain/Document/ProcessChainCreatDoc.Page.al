namespace BeTerna.PDM.ProcessChain.Document;
using BeTerna.PDM.ProcessChain.TargetDocument;
using Microsoft.Purchases.Document;
/// <summary>
/// [PDM]
/// Modules: [ProcessChain] 
/// </summary>
page 5407734 "Process Chain Creat Doc"
{
    ApplicationArea = All;
    Caption = 'Process Chain Create Document';
    PageType = Card;
    SourceTable = "Process Chain Ln";
    UsageCategory = None;
    Extensible = true;
    Permissions = tabledata "Process Chain Hdr" = r;
    layout
    {
        area(Content)
        {
            group(General)
            {
                Caption = 'General';
                field("Item No."; Rec."Item No.")
                {
                    Editable = IsItemNoEditable;
                }
                field("Task Code"; Rec."Task Code")
                {
                }
                field("Task Description"; Rec."Task Description")
                {
                }
                field("Task Description 2"; Rec."Task Description 2")
                {
                }
                field(Responsibility; Rec.Responsibility)
                {
                }
                field("Due Date"; Rec."Due Date")
                {
                }
                field(Status; Rec.Status)
                {
                }
                field("Target Type"; Rec."Target Type")
                {
                }
                field("Target No."; Rec."Target No.")
                {
                    AssistEdit = true;

                    trigger OnAssistEdit()
                    var
                        PCTargetDocumentMgt: Codeunit "Proc Chain Target Document Mgt";
                    begin
                        PCTargetDocumentMgt.HandleTargetDocumentForProcessChain(Rec, false, true);
                    end;
                }

                field("Receiver Type"; Rec."Receiver Type")
                {
                }
                field(Receiver; Rec.Receiver)
                {
                }
                field("Receiver Name"; Rec."Receiver Name")
                {
                }
            }
            group(Input)
            {
                Caption = 'Input';
                field("Quantity Type"; Rec."Quantity Type")
                {
                }
                field("Variant Code"; Rec."Variant Code")
                {
                }
                field(Quantity; Rec.Quantity)
                {
                }
            }
        }
        area(FactBoxes)
        {
            part(Control1117300001; "BET FN Item Picture Part")
            {
                SubPageLink = "No." = field("Item No.");
                Visible = not UseAssignedColours;
            }
            part(Control1117300003; "BET FN Model Assgd Colrs FactB")
            {
                SubPageLink = "Item No." = field("Item No.");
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
        area(Processing)
        {
            action("&Create Document")
            {
                Caption = 'Create Document';
                ToolTip = 'Create Document';
                Image = NewDocument;
                Visible = not HasTargetDocument;

                trigger OnAction()
                var
                    PCTargetDocumentMgt: Codeunit "Proc Chain Target Document Mgt";
                begin
                    PCTargetDocumentMgt.HandleTargetDocumentForProcessChain(Rec, true, true);
                    CurrPage.Update(false);
                end;
            }
        }
        area(Navigation)
        {
            action("&Show Document")
            {
                Caption = 'Show Document';
                ToolTip = 'Show Document';
                Image = View;
                Visible = HasTargetDocument;

                trigger OnAction()
                var
                    PCTargetDocumentMgt: Codeunit "Proc Chain Target Document Mgt";
                begin
                    PCTargetDocumentMgt.HandleTargetDocumentForProcessChain(Rec, false, true);
                end;
            }
        }
        area(Promoted)
        {
            group(Category_Process)
            {
                Caption = 'Process';

                actionref(CreateDocument_Promoted; "&Create Document")
                {
                }
                actionref(ShowDocument_Promoted; "&Show Document")
                {
                }
            }
        }
    }
    var
        FashionSetup: Record "BET FN Fashion Setup";
        UseAssignedColours: Boolean;
        IsItemNoEditable: Boolean;
        HasTargetDocument: Boolean;

    trigger OnOpenPage()
    var
        HelpersSetup: Codeunit "BET FN Helpers - Setup";
    begin
        HelpersSetup.GetFashionSetup(FashionSetup);
        UseAssignedColours := FashionSetup."Item Picture Level" = FashionSetup."Item Picture Level"::"Assigned Colours";
        ;
    end;


    trigger OnAfterGetRecord()
    var
        ProcessChainHdr: Record "Process Chain Hdr";
    begin
        // Page is editable as long as no target document has been created yet
        // Status check will be performed when creating the document
        CurrPage.Editable := (Rec."Target No." = '');

        IsItemNoEditable := false;
        if ProcessChainHdr.Get(Rec."Document No.") then
            IsItemNoEditable := ProcessChainHdr."Source Type" = Database::"Purchase Header";

        HasTargetDocument := Rec."Target No." <> '';
    end;
}
