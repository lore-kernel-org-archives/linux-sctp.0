Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795884466;
	b=J0ebD/LSTY9jLj1oxrlwQw7tXuhRoK/J81z5QT++WD1e0z/imuWEhMjQawvRlfhCxdMM
	 xIwW7OEOP4PgN7BRSviAU7lUnG8w6dHmi6U+3TvC8F/6Ztl1zDyGQBTpBGbHWaBFZ8spW
	 fDCpXgsfykBUi6FZlB8jkrFopIpiKYwfhRnOPQLrRkf84YN7oU7QpgrZcnVT2ihCWBHSE
	 nRb3ut/RpDFMbw/XgR1ZBFOO4Hdff2Egl/zKn3MpEQqzQxu8GpnU7YTi5qJ3sPp8aWqoh
	 BpeR4e2UqixptuxsaFwMDuXzJ8U+qivj9k0Xn07Qfs2u6p35FoIOMFglNlcLiyULddw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795884466;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=3596HjROiJ7Gn+b50hg/QKmPEcTqxtsdfJ1GBmuz0HE=;
	b=nAZ99e44UlfqZlN99rgExHgVOvEkpl2Xmc/yNiAn49jlYK/3Bj+wH2s95pqcdXkKCmM0
	 0QdYrqARN2B+gV3/uM1SLTe1kcEo1XbHNYUfNpPUpPYV7BJ7PnW4S0URCdt0PyHAQoeXh
	 K/LCMoAEpvMlIJjDbKyxPpr2hFSfP4n8Ms+mclxkvNlITj8NoJf7AN38ZOW/Xtsw622fT
	 Bunq4eztqiSQCMwBUY+QvM3D3RnIy/O2MH1kSK+g02RvBB1ZU1TIMDyGnOsjiTwRauMYZ
	 02bTQ+MwyYwKutHpdQ7ZWPQTn+lRXXcy/cAMqfbdJ8v+wRA14qBeEBYPtHqfJi0EPOQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=oAPBQilS;
	arc=none smtp.remote-ip=209.85.218.48
Received: from mail-ej1-f48.google.com (mail-ej1-f48.google.com [209.85.218.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AFB43606A321
	for <linux-sctp@vger.kernel.org>; Sat, 28 Nov 2026 16:47:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AFB43606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=oAPBQilS
Received: by mail-ej1-f48.google.com with SMTP id a640c23a62f3a-c5118deebcfso1354672866b.1
        for <linux-sctp@vger.kernel.org>; Sat, 28 Nov 2026 08:47:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1795884464; x=1796489264; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=3596HjROiJ7Gn+b50hg/QKmPEcTqxtsdfJ1GBmuz0HE=;
        b=oAPBQilS6SdL6dhnqxjYWESVAMBCyXzmgNlz6JuvK3izxH88rkeI2jAqHwmbtfFXje
         9+vsIyCxST0GqmxQKdg9e0qouVp1lyBy1TIq2fCXadVLY/JxFQ3BM9n38bHUf2xTjo8L
         LqyXEQQi9Psv5bJmJrKazs6xB2j8z3O+J8dvnEThty5hPkpHUlKu91r0cIXIlVL9YiFh
         1FVuKncBxj5WhyTXmrG1fURMS/wckaMlzcQTcIkiGGEo1vVPvO1y0Vhcd/QSbw0QiMTh
         7V9VanvWjKkeTNIHOrTgRcKXBpcyLj3QcWknb0qJMJfHCZbG9khTgSZEFO4F6QrQ7PyZ
         MG2A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795884464; x=1796489264;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3596HjROiJ7Gn+b50hg/QKmPEcTqxtsdfJ1GBmuz0HE=;
        b=NrxnAXj+2k/CGUHQVtxRc7JYhAN/VvZLszvG9dUTRpyUYWGlxgs0vyUeEFkCfXv5zq
         ifcShxuNiTvMszlGmKT8J3hkUR8kG4swUOia5VdfvQMMIJLjiQECvF8hfYulrx6NiK5+
         /cUZ6z100zbTPuh49ShfB5C0kcsSkEFIsyhitcux6iFowUitwKcdPozJ2YtnR+s8Zbx3
         y6Y/lFjZkd3H+PsYNYtJIJvVZqtouaM0/E9r2bSOiT8z5uNTOaObCuWOL9ldJugY+JPJ
         3fy1IxTRrtInJmMHZTxqST+RcYEcgJ9YO5AEMAItLGAqf1cLKVyxz1affPL42Rxec0sZ
         QOYQ==
X-Forwarded-Encrypted: i=1; AL+hErEdWGuqb3CuheKaD5ytAgWu61SryEWNFa5GzW4UZocw3ydr9Jg5gQ+GJiVLEY7H8xdGnMrwW5KTlCHo@vger.kernel.org
X-Gm-Message-State: APuU4Z/mVeSVkbfJB5eGzkrsXvpBfzBiXfTbOGXdYSnrERJXWAsxET7q
	jZu/WWIb0dyDa4k6VZ9KFrg36VODa+LqO3M5tRnpdm4plcJfH0laZtPC3/uzJaAvaw==
X-Gm-Gg: AZFdTZcGdwH4oHqlmIPo3BiWisZudp/Ckxo1vyQvdD+//eQKOsmyQmg+sg8V+zUk4Il
	JCSZUmNTFJXUJctGeV9MkJDOAue2SFnFYpx6eLSN44LpHTKbiOagBPRXszkZYaAC5iUedG7VMrn
	FrSm7tBuY6fRQ4OUZsLFfpSawSqNMGCRwoa8aGN49BE3obLExF7NtFX3kVNoaTUftQouh4vTUjg
	Z2HxVnmOpspsulYc8DfgrFYHRIamt0vvorpwHSEK3TZ4LMIrQIlFWqYkFQs3FovfPGlp6rpSrry
	B+1LK9T9ujTJB41ehnCKgXtrUKAqciekpIpitNr9Mblo9fZ8TggS39p9UfmokWgGt0YVNgcHpAM
	OIcjm122UkIAa/m0qUZtUI47cORCtnM50R/C/fz3N+mSRvSIWXeJvkqqWdi7W4etTiMHAzTw9VF
	zYf3k5fDyER55LWFmlHzFTRKdoBSbgwmlnhfFuCxhcGTAAihWQ8RJzhyV7xWfloH39QTO4jWvnx
	PJzyoWHt+4oxe7I1fL7KDDHwAOqRVImZBcZNQXtca0ON/zh+grZdN30PNaqWqWKHToDsKLtdbew
	+JoombGJrhXKR4x/SpkyiZfU5Q1oCyqHxu6vxTepVBL94NTCjXxZ0tU3CJhDIg1JgxQCDzDsL0f
	B/yFRoEEZtof/A3Jzm2AP0RlFycja5GOh3JkoK5ioTVNbxsVis/19IxmkoieEtTicxhgcghr19A
	Qcz42cqnGoMmn/Pv4thAxrLSidgaLxZ/UZ2Cz4ZVzRYfIg7xSqieBTxa/PxEDQiFc3L5BoUxG8T
	4YxMsqqVKAiEuXPM0pi/9YijAbN7ZReC1XGUlEajatWx6X6vH0WGheebc4uBwwdHuyYAKokhrni
	C2cZDSC31AKbig==
X-Received: by 2002:a17:907:3f20:b0:c29:4fcb:2886 with SMTP id a640c23a62f3a-c51d34ed7ecmr506540366b.39.1795884463788;
        Sat, 28 Nov 2026 08:47:43 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([185.152.145.248])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513aea3537sm954356166b.36.2026.11.28.08.47.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 08:47:43 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: netdev@vger.kernel.org
Cc: davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	horms@kernel.org,
	willemb@google.com,
	willemdebruijn.kernel@gmail.com,
	ncardwell@google.com,
	kuniyu@google.com,
	alice.kernel@fastmail.im,
	wang.zhan@smartx.com,
	marcelo.leitner@gmail.com,
	lucien.xin@gmail.com,
	linux-sctp@vger.kernel.org,
	dsahern@kernel.org,
	steffen.klassert@secunet.com,
	nbd@nbd.name
Subject: [PATCH net 0/3] net: gso: segment length of encapsulated GSO packets
Date: Sat, 28 Nov 2026 17:47:40 +0100
Message-ID: <cover.1795884313.git.julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
X-Mailing-List: linux-sctp@vger.kernel.org
List-Id: <linux-sctp.vger.kernel.org>
List-Post: <mailto:linux-sctp@vger.kernel.org>
List-Help: <mailto:linux-sctp+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sctp+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sctp+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sctp+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

skb_gso_transport_seglen() returns the length of one segment of a GSO
packet, which the MTU checks of IPv4 and IPv6 forwarding and output
compare with the MTU. For an encapsulated packet it counts from the
inner transport header and adds the inner L4 header: fraglist GRO
leaves the inner transport header unset for the inner flow of a tunnel,
and the inner UDP and SCTP headers are not counted.

Patch 1 sets the inner transport header in the fraglist completion of
TCP and UDP GRO, IPv4 and IPv6.
Patch 2 counts the inner UDP header of encapsulated UDP GSO packets.
Patch 3 counts the SCTP header of encapsulated SCTP GSO packets.

Per issue:
- Trigger: patch 1, tunnel traffic from the network (VXLAN, FOU/GUE,
  GRE, IPIP, SIT) forwarded by a host whose ingress has rx-gro-list on;
  patch 2, UDP GSO packets in a UDP tunnel (UDP GRO behind a tunnel
  socket, UDP_SEGMENT over VXLAN) forwarded or sent over a smaller MTU;
  patch 3, SCTP over UDP (net.sctp.udp_port and encap_port set)
  forwarded over a smaller MTU.
- Impact: patch 1, the forwarded aggregates are dropped or their
  segments checked against the MTU with a wrong length; patches 2 and
  3, segments of up to 8 or 12 bytes over the MTU leave whole and are
  lost further on. No memory safety issue. CVSS 3.1: 3.7
  (AV:N/AC:H/PR:N/UI:N/S:U/C:N/I:N/A:L).
- Until the fix lands: patch 1, ethtool -K <ingress> rx-gro-list off;
  patches 2 and 3, nothing short of the fix.
- Found: by Sashiko reviews of earlier versions of "ipmr: forward GSO
  multicast packets".

Tested in QEMU (KVM) with network namespaces, on net (28a371228d4e):
- VXLAN with an inner UDP or TCP flow over IPv4 or IPv6, outer UDP
  checksum zero or set, rx-gro-list on the router, forwarded unicast
  over a 1400-byte route, 1000 packets per case: net delivers 35 to 195
  per case (2 runs of 12 cases); with this series all 1000 arrive with
  valid outer and inner checksums, also with checksum offload on the
  egress (5 runs, one with KASAN).
- An SCTP association over UDP with a 1500-byte path MTU through a
  router whose egress MTU is 1496 bytes: on net the router hands the
  egress 20 (IPv4) and 28 (IPv6) GSO packets with segments of up to 1500
  bytes (2 runs); with this series none (5 runs, one with KASAN).

Changes since "ipmr: forward GSO multicast packets" v6, whose patches 1
and 3 are patches 1 and 2 here:
- Split out of the ipmr series (Willem de Bruijn).
- Patch 3 (new): count the SCTP header in the encapsulated branch of
  skb_gso_transport_seglen() (Sashiko on v6 patch 3).
- Patches 1 and 2: name the IPv6 users of the segment length in the
  commit message.
- Rebase onto net.
- ipmr v6: https://lore.kernel.org/netdev/cover.1795295554.git.julius@bairaktaris.de/

I used Claude (Anthropic) to help write these patches.

Julius Bairaktaris (3):
  net: gro: set the inner transport header of encapsulated fraglist
    packets
  net: gso: count the inner UDP header of encapsulated UDP GSO packets
  net: gso: count the SCTP header of encapsulated SCTP GSO packets

 net/core/gso.c           | 4 ++++
 net/ipv4/tcp_offload.c   | 3 +++
 net/ipv4/udp_offload.c   | 3 +++
 net/ipv6/tcpv6_offload.c | 3 +++
 net/ipv6/udp_offload.c   | 3 +++
 5 files changed, 16 insertions(+)


base-commit: 28a371228d4eb4857cc31eeb1a0d7d01e9c3ea2f
-- 
2.53.0

