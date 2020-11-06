/// <summary>
/// [be-commerce]
/// Modules: 
/// </summary>
report 5407541 "Calc Item Check Properties"
{
    ApplicationArea = All;
    UsageCategory = Administration;
    ProcessingOnly = true;
    UseRequestPage = true;

    dataset
    {
        dataitem("Webshop Channel"; "Webshop Channel")
        {
            RequestFilterFields = "Code";
            dataitem(Item; Item)
            {
                RequestFilterFields = "Webshop Item", "Item Category Code", "Main Waregroup", "No.", "No. 2";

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
        ItemPropertiesCockpit_LP: Page "Item Properties Cockpit";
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
        Item.SetFilter("Webshop Item", '%1', true);
    end;

    var
        TempItemPropertiesCheckBuffer_GTT: Record "Item Properties Check Buffer" temporary;
        DialogMgt_GC: Codeunit "Dialog Mgt.";
}

