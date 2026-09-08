codeunit 5079482 "BET FN C150 System Init. EH"
{
    Access = Public;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"System Initialization", OnAfterLogin, '', false, false)]
    local procedure SystemInitialization_OnAfterLogin()
    var
        BETFNFashionCheckMgt: Codeunit "BET FN Fashion Check Mgt";
    begin
        // optional show message with database information (test/live) 
        BETFNFashionCheckMgt.ShowSystemMessage();
    end;
}
