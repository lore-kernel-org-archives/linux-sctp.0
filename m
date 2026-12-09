Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796843870;
	b=Fp9FIFDNZonNIHHmefZ105deuFFKSsElwD4ySMSl+7qGBXhPc87BnBTEdq7IOtLNqb2s
	 uykCQNVGSIj/TQS6w7QH3JQ6OA30HYpDVKKnV2KGoXhWvn7KLsYDMPlEOmjBVJCkIMlPF
	 2wNcYy8l7K7eagMqrR7bXQa2aQziClV8MvLfaVPIYu8HIcj4RXrwsTTL33OWRjri8EBzG
	 jtucc1LKKwIS4qlCk6i5nudW/9UvAkkmFlhhG2PTdgX7+DgXXQHGdYYPC5r3QqbD1oXim
	 paMFt0zwLQ/D5Bm8f5AwBvCayqZb9BxhxJA4N3g2XzQyC0R1BXcWSAEPu5ciJHmirzg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796843870;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=AplzvHz7EBKHomgaexiPWDsWvhabQSA+EKZg5mE5SMI=;
	b=HnhFwK0rr+m2UonOHJGdy8esb0qgstKMXSCLwbmRGZZbrz2yJUj7jomw3pkIcMUwdQem
	 E8tmIBWATGRFDgaQGH7QdaWDfUpOXMg7jml3uGfu0clExMJSmAfUmjm3WxMcHvUAHToFd
	 9unMRL0CklO0Pw0V5vnf9gmNDOcZ9+PTstRbHyr+mZOamSs5825W2FA0B54KLpp4sm9OY
	 Dv2L7ppJNbAeTJSF6wvZZfoLwIJUSYk0Wc9ROfkuunoHVBUwpPT6K7qGRys1Gni7vDh1V
	 uuymFGZRoRn2Sj20AYhgYrmXhxAHBULqK9PgSFZ/GVmiQdJZiXjkofzdSH5z+a/Pbdg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cellusys.com;
	spf=pass smtp.mailfrom=cellusys.com;
	dkim=pass header.d=cellusys.com header.i=@cellusys.com header.a=rsa-sha256 header.s=google header.b=K5w+A8Wb;
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B5D1606A323
	for <linux-sctp@vger.kernel.org>; Wed,  9 Dec 2026 19:17:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1B5D1606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=cellusys.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cellusys.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=cellusys.com header.i=@cellusys.com header.a=rsa-sha256 header.s=google header.b=K5w+A8Wb
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4bba60271d7so10531255e9.2
        for <linux-sctp@vger.kernel.org>; Wed, 09 Dec 2026 11:17:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=cellusys.com; s=google; t=1796843867; x=1797448667; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=AplzvHz7EBKHomgaexiPWDsWvhabQSA+EKZg5mE5SMI=;
        b=K5w+A8WbavBvChEKCtuD4axgEqz7rBtqT8EpefXJcVac3p7hc1X3DrV5jHjOy/cPZX
         RZbtxuj6uZJa35itLZEGSzJ2jryi8m5F9IvkhvdsgIEBPV9gjlS9wfIzuQrCdy774qF7
         JlhQYLafpTw2+9m5RU72GZkyagDaL0FrWa/OIskeYWai7ChrKr58XD+AwyYlvKDg6wbB
         ks2PuKTYgOvGqy3m93cHKX0YXzOu1wj4SFXevt9Vv2z38NEHCCLyw4Hzpu62V2n+G78i
         nB0DVBcZBQMk8tDsw4dByoz8wMXzaFY2kMlvEFTRdUpc/uKbUWM/5fT02P8IoxDkomdF
         RFoQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796843867; x=1797448667;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=AplzvHz7EBKHomgaexiPWDsWvhabQSA+EKZg5mE5SMI=;
        b=nYm/VYie3j4BY3fG0NCihbAYQ1HV7kzFhyPBzdbTD1MWVMNKVhrvM5ixSNQ9AXdOHP
         yA0awpir5sALp9SDv0ftkft6LFAQ3bNzk8L5M0Jc8bLH0LD5u5mzpm/yozMJAGegOAWn
         TTZfx3X3FDv9nlKs2Ob0bXRnaxmFw2Jrbo7Cy/YB0Gc6mYQf6S3N8M9KfCmOk/UQ1mzG
         81LNnYYQ8eJSO9LY+67qieyvlxwHi/XMCDtjEFS73hsGX/AXkUXE8nwOVbLwojp66kNq
         Xfj8+mvjJXIHpAP/pwcEJ00P7huM6/0pL28zWONfXLjDin9HbiHTIx5p3K81R8APmxI7
         p81A==
X-Gm-Message-State: APuU4Z/YK+UKEAwIkQqxjA4uI5AGvnxOXA3uuZrf9bqMBDeaV9mzse7/
	3AQ8IbbwklRfB15EfldprqeBqdIo+Y03Yuu+/JX4zOpt2GqR0KomFIHRaQu2oBaIAwg=
X-Gm-Gg: AZFdTZfActz6xWKm6A0BU4e2LhpDidbcqBhPkYtxEVZVqiSSY0WfI49G66noXffQlA3
	z3geWLFm9TUbr5fEwfHH5BE2oBgXKYl4d8p0FPS9Nt4uErs8jZe15bu7EtCuKW8tCp3X+s6Pk07
	MIm+A5SMO88iSaRLs9b8YI14zUdJS4hbYgbdXPA8rQVtGpZsAdiYWxvfTNBXvR9+55C22SfBGN8
	dQ0WM0yfIyAoeaAnXS+8glsXq4Bw7fZUWNJaNBFzO4BMDDCp64UbgTlEYwe2cLBSsWz6oAzWNgl
	vvq/kIq2q0mCzDPrcA7UwXbSE/F5kc8odENgbVVKtNXakLu4BzGWpqw/eBPrpEEV4ObeaSs6Lfg
	dHp9WjGp5fFs0XN9TlvacMWtvianNcW9VDyXw68tjFEMzL6hWtiB+5l6SwB9bjR/xQ3Thy9GFDm
	De0NsQOPSlhyVlmaSQk9enWDW/eiSCjtQw7uiuaLyuCxCSsO1jQv2Mtmwzaow4p4SsuyRcvJsr5
	mTct7vzGULCjKtqsAIO1cUwbHfGs0VzHy4nUbAd+6utrLXcbfsbzsBM5OAyozGUObKT/ChDKhYo
	JxLjKbLaVQGTUTMNys7MfeFMbimcAkYIxqhKldlwINU0+TJPFJ/5IMk/uN0bVpVVGDYkLO8TQ5s
	iX0kcIZrK7oBSPEbZXN7Odoal5vvFxnLZI+J3K3lB
X-Received: by 2002:a05:600c:630f:b0:4bb:7571:5743 with SMTP id 5b1f17b1804b1-4bc0ed4822cmr67751815e9.27.1796843867498;
        Wed, 09 Dec 2026 11:17:47 -0800 (PST)
Received: from dscRocky-build.localdomain (ip-83-147-170-154.wfd.metro.digiweb.ie. [83.147.170.154])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc19ff5277sm7679415e9.15.2026.12.09.11.17.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 11:17:47 -0800 (PST)
From: Warren Briggs <wbriggs@cellusys.com>
To: Marcelo Ricardo Leitner <marcelo.leitner@gmail.com>,
	Xin Long <lucien.xin@gmail.com>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>
Cc: linux-sctp@vger.kernel.org,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Warren Briggs <wbriggs@cellusys.com>
Subject: [PATCH net v5 0/2] sctp: peer state after an INIT collision or a peer restart
Date: Wed,  9 Dec 2026 14:17:05 -0500
Message-ID: <20261209191707.3301-1-wbriggs@cellusys.com>
X-Mailer: git-send-email 2.43.7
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

Patch 1 is v5 of "sctp: carry peer capabilities across an INIT
collision". Its changes since v4 are listed in the patch.

v4: https://lore.kernel.org/all/20260928190401.1641260-1-wbriggs@cellusys.com/

Patch 2 is new. While testing the restart part of patch 1, a stream
reconfiguration request still pending when the peer restarts was
found to make every later request on the association fail. The
problem is already in net and is not caused by patch 1, but its fix
relies on patch 1 taking strreset_outseq from the new association, so
the two are sent together.

Not covered by this series: when an INIT collision is resolved on an
association that is already established, sctp_sf_do_dupcook_b() does
not tear down an ASCONF still in flight, as sctp_sf_do_dupcook_a()
does on a restart, while patch 1 takes addip_serial from the new
association in that branch. That case needs its own look and is left
for a separate patch.

Testing. Both patches were tested on net at 06fe740f7bec, built and
booted as the running kernel with sctp as a module. Three sctp
modules were compared on that kernel: net unchanged, net with patch
1, and net with both patches. Each test ran in a network namespace
with both ends of every association on the same host, using plain
sockets only.

INIT collisions happen in practice when both ends of a link connect to
each other at the same time, for example M3UA or Diameter peers that
both reconnect after a link failure. For testing, one was made on
demand: one socket connects before anything is bound at the peer's
address, and the ABORT that draws is dropped with iptables, so the
socket stays in COOKIE_WAIT. A second socket is then bound to that
address and connects to the first, and the kernel resolves the two as
a collision. The surviving association's peer state was read back and
exercised in both directions.

Read back from the collided association:

prsctp_capable   SCTP_PR_SUPPORTED            unpatched 0, patched 1
reconf_capable   SCTP_RECONFIG_SUPPORTED      unpatched 0, patched 1
asconf_capable   SCTP_ASCONF_SUPPORTED        unpatched 0, patched 1
ecn_capable      SCTP_ECN_SUPPORTED           unpatched 0, patched 1
ipv4_address     sctp_diag sctpi_peer_capable unpatched 1, patched 0,
                 with the peer advertising IPv6 only
ipv6_address     sctp_diag sctpi_peer_capable unpatched 1, patched 0,
                 with the peer advertising IPv4 only

Outbound, sent by the collided association with patch 1:
 - SCTP_RESET_STREAMS puts a RE-CONFIG on the wire; unpatched, the
   call fails with ENOPROTOOPT and nothing is sent.
 - sctp_bindx(SCTP_BINDX_ADD_ADDR) puts an ASCONF on the wire;
   unpatched, nothing is sent.
 - a PR-SCTP message it abandons is followed by a FORWARD TSN;
   unpatched, none is sent.
 - DATA it receives in a CE-marked packet is answered with an ECNE;
   unpatched, none is sent.

Inbound, sent by the peer to the collided association, with patch 1:
 - a FORWARD TSN is accepted; unpatched, it is answered with ERROR
   cause 6.
 - a stream reset request is performed; unpatched, it is answered
   with bad sequence number.
 - an ASCONF (set primary) gets an ASCONF-ACK; unpatched, none.
 - the adaptation layer indication in the peer's INIT reaches the
   application with the value sent; unpatched, it does not.

Peer restart: the peer of an established association was aborted
with its ABORT dropped, then reconnected from the same address and
port, raising SCTP_RESTART on the surviving association. That
association sent one ASCONF and one stream reset request before the
restart and one of each after. Unpatched, after the restart the
ASCONF got no ASCONF-ACK and the stream reset request was answered
with bad sequence number. With patch 1, the ASCONF was acknowledged
and the stream reset was performed.

Pending request across a peer restart: as above, but with one request
left unanswered across the restart by dropping the peer's RE-CONFIG
answers until the restart had completed. This was done for an
outgoing SSN reset, an add outgoing streams request and an
association reset. Without patch 2, the old request was retransmitted
after the restart and answered with bad sequence number, and a new
request of the same kind then failed too (tested unpatched for all
three, and with patch 1 alone for the first two). With patch 2, the
old request was not retransmitted, the application got a FAILED
event for it, the outgoing streams were back as they were before the
request, data was sent on stream 0, and a new request of the same
kind was performed.

Pending request never transmitted: sctp_bindx(SCTP_BINDX_REM_ADDR) was
asked to remove the association's last address, so the delete was kept
pending and every control chunk other than ASCONF was held back, and
an add outgoing streams request was then queued but never sent. The
peer then restarted. A Linux peer sends its COOKIE ECHO to the source
of the INIT ACK, which is an address the existing association does not
know yet, so for the test it was sent to the address the peer first
connected to instead. With patch 2 the application got a FAILED event
for the request and the outgoing streams were back as they were before
it. This case relies on patch 2 finding the request without the
transport check: with that check, there was no event and the added
streams stayed.

Warren Briggs (2):
  sctp: carry peer capabilities across an INIT collision
  sctp: drop a pending stream reconf request on peer restart

 include/net/sctp/structs.h |   1 +
 net/sctp/associola.c       |  14 ++++
 net/sctp/stream.c          | 150 +++++++++++++++++++++++++++++++++++--
 3 files changed, 158 insertions(+), 7 deletions(-)


base-commit: 06fe740f7becfac128bb83c66326184e2c5ffa93
-- 
2.43.7

