codeunit 5079292 "BET FN Stor Serv Auth SAS URL" implements "Storage Service Authorization"
{
    var
        Query: Text;

    /// <summary>
    /// Authorizes an HTTP request by providing the needed authorization information to it.
    /// </summary>
    /// <param name="HttpRequest">The HTTP request to authorize.</param>
    /// <param name="StorageAccount">The name of the storage account to authorize against.</param>
    procedure Authorize(var HttpRequest: HttpRequestMessage; StorageAccount: Text)
    var
        Uri: Codeunit Uri;
        UriBuilder: Codeunit "Uri Builder";
        UriText, QueryText : Text;
    begin
        UriText := HttpRequest.GetRequestUri();
        UriBuilder.Init(UriText);
        QueryText := UriBuilder.GetQuery();

        QueryText := DelChr(QueryText, '<', '?'); // remove ? from the query
        QueryText += Query;
        UriBuilder.SetQuery(QueryText);
        UriBuilder.GetUri(Uri);

        HttpRequest.SetRequestUri(Uri.GetAbsoluteUri());
    end;

    procedure SetQuery(Q: Text)
    begin
        Query := Q;
    end;
}