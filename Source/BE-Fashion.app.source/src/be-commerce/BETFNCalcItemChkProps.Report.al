/// <summary>
/// [be-commerce]
/// Modules: 
/// </summary>
report 5407541 "BET FN Calc Item Chk Props"
{
    ApplicationArea = All;
    UsageCategory = Administration;
    ProcessingOnly = true;
    UseRequestPage = true;

    dataset
    {
        dataitem("Webshop Channel"; "BET FN WS Channel")
        {
            RequestFilterFields = "Code";
            dataitem(Item; Item)
            {
                RequestFilterFields = "BET FN WS Item", "Item Category Code", "BET FN Main Waregroup", "No.", "No. 2";

                trigger OnAfterGetRecord()
                begin
                    DialogMgt_GC.UpdateDialogMultiLine(2, 0);
                    if TempItemPropertiesCheckBuffer_GTT.Get("Webshop Channel".Code, Item."No.") then
                        Error('Schweigen');
                    TempItemPropertiesCheckBuffer_GTT.Init();
                    TempItemPropertiesCheckBuffer_GTT."Webshop Channel Code" := "Webshop Channel".Code;
                    TempItemPropertiesCheckBuffer_GTT."Item No." := Item."No.";
                    TempItemPropertiesCheckBuffer_GTT."Item No. 2" := Item."No. 2";
                    TempItemPropertiesCheckBuffer_GTT.Insert();
                end;

                trigger OnPreDataItem()
                begin
                    //DialogMgt_GC.UpdateCountArray(2,COUNT,FALSE);
                end;
            }

            trigger OnAfterGetRecord()
            begin
                //DialogMgt_GC.UpdateDialogMultiLine(1,0);
            end;

            trigger OnPreDataItem()
            var
            // DialogArray_L: array[5] of Text[100];
            // CalcualteDataLbl: Label 'Calculate Data';
            begin
                TempItemPropertiesCheckBuffer_GTT.Reset();
                TempItemPropertiesCheckBuffer_GTT.DeleteAll();

                //Clear(DialogMgt_GC);

                //Clear(DialogArray_L);
                //DialogArray_L[1] := TABLECAPTION;
                //DialogArray_L[2] := Item.TABLECAPTION;

                //DialogMgt_GC.OpenDialogMultiLine(2,DialogArray_L,Text001_L);
                //DialogMgt_GC.UpdateCountArray(1,COUNT,FALSE);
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

    trigger OnPostReport()
    var
        ItemPropertiesCockpit_LP: Page "BET FN Item Properties Cockpit";
    begin
        //DialogMgt_GC.CloseDialog();

        if not TempItemPropertiesCheckBuffer_GTT.IsEmpty() then begin
            Clear(ItemPropertiesCockpit_LP);
            ItemPropertiesCockpit_LP.SetTempRecord(TempItemPropertiesCheckBuffer_GTT);
            ItemPropertiesCockpit_LP.Run();
        end;
    end;

    trigger OnPreReport()
    begin
        Item.SetFilter("BET FN WS Item", '%1', true);
    end;

    var
        TempItemPropertiesCheckBuffer_GTT: Record "BET FN Item Properties Chk Buf" temporary;
        DialogMgt_GC: Codeunit "BET FN Dialog Mgt";
}

