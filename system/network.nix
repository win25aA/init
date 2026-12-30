{ lib, ... }:

lib.mkMerge [

  {
    networking.networkmanager.enable = true;
  }

  #dns
  {
    networking.nameservers = [
      "1.1.1.1"
      "1.0.0.1"
    ];

    services.resolved = {
      enable = true;
      settings.Resolve.DNSOverTLS = true;
    };
  }

  #zapret
  {
    services.zapret = {
      enable = false;
      params = [
        "--filter-udp=50000-50100"
        "--dpi-desync=fake"
        "--dpi-desync-any-protocol"
        "--dpi-desync-repeats=6"
        "--new"
        "--filter-tcp=443"
        "--dpi-desync=fakedsplit"
        "--dpi-desync-fooling=ts"
        "--dpi-desync-split-pos=1"
      ];
      httpSupport = true;
      udpSupport = true;
      udpPorts = [ "50000:50100" ];
      configureFirewall = true;
      whitelist = [
        "youtube.com"
        "googlevideo.com"
        "ytimg.com"
        "ggpht.com"
        "youtu.be"
        "discord.com"
        "discordapp.com"
        "discord.gg"
        "discordapp.net"
        "instagram.com"
        "cdninstagram.com"
        "fbcdn.net"
        "rutracker.org"
      ];
    };
  }

  {
    services.zapret2 = {
      enable = false;

      firewall = {

        interfaces = [ "enp2s0" ];
        tcpPorts = [
          443
          2053
          2083
          2087
          2096
          8443
        ];
        udpPorts = null;
      };

      profiles.generalTLS = {
        priority = 50;
        hosts.include = [
          "^dns.google"
          "^dns.quad9.net"
          "^dns.nextdns.io"
          "^doh.opendns.com"
          "^doh.cleanbrowsing.org"
          "^freedns.controld.com"
          "^wikimedia-dns.org"
          "cloudflare-ech.com"
          "encryptedsni.com"
          "cloudflareaccess.com"
          "cloudflareapps.com"
          "cloudflarebolt.com"
          "cloudflareclient.com"
          "cloudflareinsights.com"
          "cloudflareok.com"
          "cloudflarepartners.com"
          "cloudflareportal.com"
          "cloudflarepreview.com"
          "cloudflareresolve.com"
          "cloudflaressl.com"
          "cloudflarestatus.com"
          "cloudflarestorage.com"
          "cloudflarestream.com"
          "cloudflaretest.com"
          "cloudfront.net"
          "dis.gd"
          "discord-attachments-uploads-prd.storage.googleapis.com"
          "discord.app"
          "discord.co"
          "discord.com"
          "discord.design"
          "discord.dev"
          "discord.gift"
          "discord.gifts"
          "discord.gg"
          "discord.media"
          "discord.new"
          "discord.store"
          "discord.status"
          "discord-activities.com"
          "discordactivities.com"
          "discordapp.com"
          "discordapp.net"
          "discordcdn.com"
          "discordmerch.com"
          "discordpartygames.com"
          "discordsays.com"
          "discordsez.com"
          "discordstatus.com"
          "zendesk.com"
          "frankerfacez.com"
          "ffzap.com"
          "betterttv.net"
          "7tv.app"
          "7tv.io"
          "localizeapi.com"
          "klipy.com"
          "live-video.net"
          "youtube.com"
          "googlevideo.com"
          "youtu.be"
          "ytimg.com"
          "ggpht.com"
        ];
        parameters = [
          "--filter-tcp=443"
          "--payload=tls_client_hello"
          "--lua-desync=fake:blob=0x00000000:ip_autottl=-4,3-20:repeats=1"
          "--lua-desync=multisplit:pos=1,midsld"
        ];
      };

      profiles.discordVoice = {
        priority = 75;
        parameters = [
          "--filter-udp=*"
          "--payload=stun,discord_ip_discovery"
          "--lua-desync=fake:blob=0x00000000000000000000000000000000:repeats=2"
        ];
      };

      profiles.discordTLS = {
        priority = 25;
        hosts.include = [
          "discord.com"
          "discordapp.com"
          "discordapp.net"
          "discord.gg"
        ];
        parameters = [
          "--filter-tcp=443"
          "--payload=tls_client_hello"
          "--lua-desync=fake:blob=fake_default_tls:tls_mod=rnd,dupsid,sni=google.com:tcp_ts=-600000:ip_id=zero:repeats=5"
          "--lua-desync=fakedsplit:pos=1,sld+1,midsld+1:tcp_ts=-600000:nofake4:ip_id=zero:repeats=5"
        ];
      };

      profiles.discordMedia = {
        priority = 100;
        hosts.include = [ "discord.media" ];
        parameters = [
          "--filter-tcp=2053,2083,2087,2096,8443"
          "--payload=tls_client_hello"
          "--lua-desync=fake:blob=fake_default_tls:tls_mod=rnd,dupsid,sni=google.com:tcp_ts=-600000:ip_id=zero:repeats=5"
          "--lua-desync=fakedsplit:pos=1,sld+1,midsld+1:tcp_ts=-600000:nofake4:ip_id=zero:repeats=5"
        ];
      };
    };
  }

  {
    programs.amnezia-vpn.enable = true;
  }
]
