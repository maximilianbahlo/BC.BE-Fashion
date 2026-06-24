namespace BeTerna.Fashion.Purchasing.DispoNOSPlanning.Document;
using Microsoft.Foundation.NoSeries;

page 5594141 "NOS Size Key Card"
{
    PageType = Card;
    ApplicationArea = All;
    UsageCategory = None;
    SourceTable = "NOS Size Key Header";
    Caption = 'NOS Size Key Card';
    Extensible = true;

    layout
    {
        area(Content)
        {
            group(General)
            {
                Caption = 'General';
                field("No."; Rec."No.")
                {
                    Editable = false;
                }
                field(Description; Rec.Description)
                {
                }
                field("Size Run Group"; Rec."Size Run Group")
                {
                    trigger OnValidate()
                    begin
                        CurrPage.Update();
                    end;
                }
            }
            part(Matrix; "NOS Size Key Matrix")
            {
            }
        }
    }

    trigger OnAfterGetCurrRecord()
    begin
        UpdateSubpage();
    end;

    trigger OnNewRecord(BelowxRec: Boolean)
    var
        PlanningSetup: Record "BET FN Planning Setup";
        NoSeries: Codeunit "No. Series";
    begin
        if Rec."No." = '' then begin
            PlanningSetup.Get(0);
            PlanningSetup.TestField("NOS Size Key Nos.");
            Rec."No." := NoSeries.GetNextNo(PlanningSetup."NOS Size Key Nos.", 0D, true);
        end;
    end;

    local procedure UpdateSubpage()
    var
        TempNOSKeyMatrix: Record "NOS Size Key Matrix" temporary;
        DispoPlanNOSMgt: Codeunit "Dispo Plan NOS Mgt";
    begin
        CurrPage.Matrix.Page.SetHeader(Rec);

        DispoPlanNOSMgt.FillTempTableSizeKey(Rec, TempNOSKeyMatrix);

        CurrPage.Matrix.Page.SetTempTable(TempNOSKeyMatrix);

        CurrPage.Matrix.Page.SetColumnsVisible();

        CurrPage.Matrix.Page.UpdateSubpage();
    end;
}
