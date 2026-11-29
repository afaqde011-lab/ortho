package com.app.orsozoxi.Others;

import com.app.orsozoxi.Adapters.DBAdapter;
import com.app.orsozoxi.Beans.RSSFeed;
import com.facebook.appevents.AppEventsConstants;
import java.io.IOException;
import java.io.InputStream;
import java.io.StringReader;
import java.net.HttpURLConnection;
import java.net.URL;
import java.util.ArrayList;
import java.util.List;
import org.xmlpull.v1.XmlPullParser;
import org.xmlpull.v1.XmlPullParserException;
import org.xmlpull.v1.XmlPullParserFactory;

/* JADX INFO: loaded from: C:\Users\Design9.AFAQ\Documents\Codex\arco\bin\dex\classes3.dex */
public class NewsFeedParser {
    public static final String CATEGORY = "category";
    public static final String CHANNEL = "channel";
    public static final String DESCRIPTION = "description";
    public static final String FEEDBURNERORIGLINK = "content:encoded";
    public static final String GUID = "guid";
    public static final String ITEM = "item";
    public static final String LINK = "link";
    public static final String PUBLISHEDDATE = "pubDate";
    public static final String TITLE = "title";
    private String category;
    private String description;
    private XmlPullParserFactory factory;
    private String feedburner;
    private String guid;
    private String link;
    String new_link = "";
    private XmlPullParser parser;
    private String pubDate;
    private RSSFeed rssFeed;
    private List<RSSFeed> rssFeedList;
    private String tagName;
    private String title;
    private InputStream urlStream;
    private String urlString;

    public NewsFeedParser(String str) {
        this.urlString = str;
    }

    public static InputStream downloadUrl(String str) throws IOException {
        HttpURLConnection httpURLConnection = (HttpURLConnection) new URL(str).openConnection();
        httpURLConnection.setRequestMethod("GET");
        httpURLConnection.setDoInput(true);
        httpURLConnection.connect();
        return httpURLConnection.getInputStream();
    }

    public String contenttag(String str) throws XmlPullParserException, IOException {
        System.out.println("Start document+" + str);
        String strReplace = str.replace("&nbsp;", " ");
        XmlPullParserFactory xmlPullParserFactoryNewInstance = XmlPullParserFactory.newInstance();
        xmlPullParserFactoryNewInstance.setNamespaceAware(true);
        XmlPullParser xmlPullParserNewPullParser = xmlPullParserFactoryNewInstance.newPullParser();
        xmlPullParserNewPullParser.setInput(new StringReader(strReplace));
        String str2 = "";
        String str3 = "";
        for (int eventType = xmlPullParserNewPullParser.getEventType(); eventType != 1; eventType = xmlPullParserNewPullParser.next()) {
            System.out.println(AppEventsConstants.EVENT_PARAM_VALUE_YES);
            if (eventType == 0) {
                System.out.println("Start document");
            } else if (eventType == 1) {
                System.out.println("End document");
            } else if (eventType == 2) {
                String str4 = str3 + xmlPullParserNewPullParser.getName();
                String name = xmlPullParserNewPullParser.getName();
                xmlPullParserNewPullParser.getAttributeValue(null, "src");
                if (name.equals("img")) {
                    this.guid = xmlPullParserNewPullParser.getAttributeValue(null, "src");
                    xmlPullParserNewPullParser.nextTag();
                } else if (name.equals("iframe")) {
                    xmlPullParserNewPullParser.getAttributeValue(null, "src");
                    xmlPullParserNewPullParser.nextTag();
                }
                System.out.println("Start tag " + xmlPullParserNewPullParser.getName());
                str3 = str4;
            } else if (eventType == 0) {
                System.out.println("2");
            } else if (eventType == 3) {
                System.out.println("End tag " + xmlPullParserNewPullParser.getName());
            } else if (eventType == 4) {
                System.out.println("Text " + xmlPullParserNewPullParser.getText());
                System.out.println("3");
                str2 = str2 + xmlPullParserNewPullParser.getText();
            }
        }
        return str2;
    }

    /* JADX WARN: Code duplicated, block: B:38:0x011d  */
    /* JADX WARN: Code duplicated, block: B:40:0x0125  */
    /* JADX WARN: Code duplicated, block: B:41:0x013e  */
    /* JADX WARN: Code duplicated, block: B:43:0x0146  */
    /* JADX WARN: Code duplicated, block: B:44:0x015f  */
    /* JADX WARN: Code duplicated, block: B:92:0x02f1  */
    /* JADX WARN: Instruction removed from duplicated block: B:40:0x0125, please report this as an issue */
    /* JADX WARN: Instruction removed from duplicated block: B:43:0x0146, please report this as an issue */
    /* JADX WARN: Instruction removed from duplicated block: B:92:0x02f1, please report this as an issue */
    public String manage(String str) {
        int i;
        String[] strArrSplit = str.split("\\r?\\n");
        String str2 = "";
        for (int i2 = 0; i2 < strArrSplit.length; i2++) {
            if (strArrSplit[i2].contains("+++")) {
                str2 = str2 + "<p style=\"text-align:center;\"><b><font color=\"#ff0000\">" + strArrSplit[i2].replace("+++", "") + "</font></b></p>\n";
            } else if (i2 == 0 && strArrSplit[i2].contains("������")) {
                str2 = str2 + "<p style=\"text-align:center;\"><b><font color=\"#ff0000\">" + strArrSplit[i2] + "</font></b></p>\n";
            } else if (i2 >= strArrSplit.length - 3) {
                str2 = str2 + "<p style=\"text-align:right;\">" + strArrSplit[i2] + "</p>";
            } else if (strArrSplit[i2].contains("�����") && strArrSplit[i2].contains("������")) {
                str2 = str2 + "<p style=\"text-align:center;\"><b><font color=\"#ff0000\">" + strArrSplit[i2] + "</font></b></p>\n";
            } else if (strArrSplit[i2].contains("������")) {
                str2 = str2 + "<p style=\"text-align:center;\"><b><font color=\"#ff0000\">" + strArrSplit[i2] + "</font></b></p>\n";
            } else if (strArrSplit[i2].contains("������") && strArrSplit[i2].contains("������") && strArrSplit[i2].contains("����")) {
                str2 = str2 + "<p style=\"text-align:center;\"><b><font color=\"#ff0000\">" + strArrSplit[i2] + "</font></b></p>\n";
            } else if (i2 > 0) {
                int i3 = i2 - 1;
                if (strArrSplit[i3].contains("������") && strArrSplit[i3].contains("������") && strArrSplit[i3].contains("����")) {
                    str2 = str2 + "<p style=\"text-align:center;\"><b><font color=\"#ff0000\">" + strArrSplit[i2] + "</font></b></p>\n";
                } else if (strArrSplit[i2].contains("������")) {
                    str2 = str2 + "<p style=\"text-align:center;\"><b><font color=\"#ff0000\">" + strArrSplit[i2] + "</font></b></p>\n";
                } else if (strArrSplit[i2].contains("�����")) {
                    str2 = str2 + "<p style=\"text-align:center;\"><b><font color=\"#ff0000\">" + strArrSplit[i2] + "</font></b></p>\n";
                } else {
                    i = i2 + 2;
                    if (!strArrSplit[i].contains("�����") || strArrSplit[i].contains("�����")) {
                        str2 = str2 + "<p style=\"text-align:center;\"><b><font color=\"#ff0000\">" + strArrSplit[i2] + "</font></b></p>\n";
                    } else if (strArrSplit[i2].contains("�����") && strArrSplit[i2].contains("������")) {
                        str2 = str2 + "<p style=\"text-align:center;\"><b><font color=\"#ff0000\">" + strArrSplit[i2] + "</font></b></p>\n";
                    } else if (strArrSplit[i2].contains("����") && strArrSplit[i2].contains("�����")) {
                        str2 = str2 + "<p style=\"text-align:center;\"><b><font color=\"#ff0000\">" + strArrSplit[i2] + "</font></b></p>\n";
                    } else if (strArrSplit[i2].contains("����")) {
                        str2 = str2 + "<p style=\"text-align:center;\"><b><font color=\"#ff0000\">" + strArrSplit[i2] + "</font></b></p>\n";
                    } else if (strArrSplit[i2].contains("����")) {
                        str2 = str2 + "<p style=\"text-align:center;\"><b><font color=\"#ff0000\">" + strArrSplit[i2] + "</font></b></p>\n";
                    } else if (strArrSplit[i2].contains("�����") && strArrSplit[i2].contains("����")) {
                        str2 = str2 + "<p style=\"text-align:center;\"><b><font color=\"#ff0000\">" + strArrSplit[i2] + "</font></b></p>\n";
                    } else if (strArrSplit[i2].contains("������") && strArrSplit[i2].contains("������")) {
                        str2 = str2 + "<p style=\"text-align:center;\"><b><font color=\"#ff0000\">" + strArrSplit[i2] + "</font></b></p>\n";
                    } else if (strArrSplit[i2].contains("������") || strArrSplit[i2].contains("���������") || strArrSplit[i2].contains("�����������")) {
                        str2 = str2 + "<p style=\"text-align:center;\"><b><font color=\"#ff0000\">" + strArrSplit[i2] + "</font></b></p>\n";
                    } else if (strArrSplit[i2].contains("������") && strArrSplit[i2].contains("�����")) {
                        str2 = str2 + "<p style=\"text-align:center;\"><b><font color=\"#ff0000\">" + strArrSplit[i2] + "</font></b></p>\n";
                    } else if (strArrSplit[i2].contains("������")) {
                        str2 = str2 + "<p style=\"text-align:center;\"><b><font color=\"#ff0000\">" + strArrSplit[i2] + "</font></b></p>\n";
                    } else {
                        str2 = str2 + "<p style=\"text-align:right;\">" + strArrSplit[i2] + "</p>";
                    }
                }
            } else if (strArrSplit[i2].contains("������")) {
                str2 = str2 + "<p style=\"text-align:center;\"><b><font color=\"#ff0000\">" + strArrSplit[i2] + "</font></b></p>\n";
            } else if (strArrSplit[i2].contains("�����")) {
                str2 = str2 + "<p style=\"text-align:center;\"><b><font color=\"#ff0000\">" + strArrSplit[i2] + "</font></b></p>\n";
            } else {
                i = i2 + 2;
                if (strArrSplit[i].contains("�����")) {
                    str2 = str2 + "<p style=\"text-align:center;\"><b><font color=\"#ff0000\">" + strArrSplit[i2] + "</font></b></p>\n";
                } else {
                    str2 = str2 + "<p style=\"text-align:center;\"><b><font color=\"#ff0000\">" + strArrSplit[i2] + "</font></b></p>\n";
                }
            }
        }
        return str2;
    }

    public List<RSSFeed> parse() {
        try {
            XmlPullParserFactory xmlPullParserFactoryNewInstance = XmlPullParserFactory.newInstance();
            this.factory = xmlPullParserFactoryNewInstance;
            this.parser = xmlPullParserFactoryNewInstance.newPullParser();
            InputStream inputStreamDownloadUrl = downloadUrl(this.urlString);
            this.urlStream = inputStreamDownloadUrl;
            this.parser.setInput(inputStreamDownloadUrl, null);
            int eventType = this.parser.getEventType();
            this.rssFeed = new RSSFeed();
            this.rssFeedList = new ArrayList();
            boolean z = false;
            while (eventType != 1 && !z) {
                String name = this.parser.getName();
                this.tagName = name;
                if (eventType == 2) {
                    if (name.equals("item")) {
                        this.rssFeed = new RSSFeed();
                    }
                    if (this.tagName.equals("title")) {
                        this.title = this.parser.nextText().toString();
                    }
                    this.tagName.equals("link");
                    if (this.tagName.equals("description")) {
                        this.description = this.parser.nextText().toString();
                    }
                    if (this.tagName.equals("category")) {
                        this.category = this.parser.nextText().toString();
                    }
                    if (this.tagName.equals("pubDate")) {
                        this.pubDate = this.parser.nextText().toString();
                    }
                    if (this.tagName.equals("guid")) {
                        this.guid = this.parser.nextText().toString();
                    }
                    if (this.tagName.equals("content:encoded")) {
                        this.feedburner = this.parser.nextText().toString();
                        System.out.println(DBAdapter.imagelink + this.feedburner);
                    }
                } else if (eventType == 3) {
                    if (name.equals("channel")) {
                        z = true;
                    } else if (this.tagName.equals("item")) {
                        RSSFeed rSSFeed = new RSSFeed(this.title, this.new_link, this.description, this.category, this.pubDate, this.guid, this.feedburner);
                        this.rssFeed = rSSFeed;
                        this.rssFeedList.add(rSSFeed);
                        this.new_link = "";
                    }
                }
                eventType = this.parser.next();
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return this.rssFeedList;
    }
}
