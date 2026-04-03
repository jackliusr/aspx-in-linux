<%@ Application Language="C#" %>

<script runat="server">

    void Application_Start(object sender, EventArgs e)
    {
        System.Diagnostics.Debug.WriteLine("Todo App Started");
    }

    void Application_End(object sender, EventArgs e)
    {
        System.Diagnostics.Debug.WriteLine("Todo App Ended");
    }

    void Application_Error(object sender, EventArgs e)
    {
        Exception ex = Server.GetLastError();
        System.Diagnostics.Debug.WriteLine($"Application Error: {ex?.Message}");
    }

    void Session_Start(object sender, EventArgs e)
    {
        // Session startup code
    }

    void Session_End(object sender, EventArgs e)
    {
        // Session end code
    }

</script>
