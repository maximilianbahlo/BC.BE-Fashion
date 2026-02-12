/// <summary>
/// [retail-action]
/// Modules: 
/// </summary>
report 5407835 "BET FN Get Retail Action Items"
{
    ApplicationArea = All;
    UsageCategory = None;
    Caption = 'Item Action Get Items';
    ProcessingOnly = true;
    Extensible = true;
    Permissions = tabledata "BET FN Retail Action Assigned" = rid,
                      tabledata Campaign = r,
                      tabledata Item = r;


    dataset
    {
        dataitem(Campaign; Campaign)
        {
            DataItemTableView = sorting("No.");
            dataitem(Item; Item)
            {
                RequestFilterFields = "No.", "Item Category Code", "BET FN Season";

                trigger OnAfterGetRecord()
                begin
                    RetailActionAssigned_GT.Reset();
                    if not RetailActionAssigned_GT.Get("No.", Campaign."No.", '') then begin
                        RetailActionAssigned_GT.Init();
                        RetailActionAssigned_GT.Action := Campaign."No.";
                        RetailActionAssigned_GT.Validate("Item No.", "No.");
                        RetailActionAssigned_GT.Insert();
                    end;

                    DialogMgt_GC.UpdateDialog(0);
                end;

                trigger OnPostDataItem()
                begin
                    DialogMgt_GC.CloseDialog();
                end;

                trigger OnPreDataItem()
                var
                    GetItemsLbl: Label 'Get Items ';
                begin
                    DialogMgt_GC.OpenDialog(Item.Count(), GetItemsLbl);
                end;
            }

            trigger OnAfterGetRecord()
            var
                CampaignHasAlreadyBeenReleasedErr: Label 'The campaign %1 has already been released.', Comment = '%1';
            begin
                TestField("BET FN Status", "BET FN Status"::Open);

                RetailActionAssigned_GT.Reset();
                RetailActionAssigned_GT.SetRange(Action, "No.");
                RetailActionAssigned_GT.SetRange(Status, RetailActionAssigned_GT.Status::Released);
                if not RetailActionAssigned_GT.IsEmpty() then
                    Error(CampaignHasAlreadyBeenReleasedErr, "No.")
                else begin
                    RetailActionAssigned_GT.SetRange(Status);
                    RetailActionAssigned_GT.DeleteAll(true);
                end;
            end;
        }
    }

    requestpage
    {

        layout
        {
        }

        actions
        {
        }
    }

    labels
    {
    }

    var
        RetailActionAssigned_GT: Record "BET FN Retail Action Assigned";
        DialogMgt_GC: Codeunit "BET FN Dialog Mgt";
}

