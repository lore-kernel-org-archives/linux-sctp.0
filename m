Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797445733;
	b=2ESPhrxCB3VHfienLGXCWS+tiGasxuss0icKAqhsSWyhOU+JpB1j80qy8Nb22SzJGalq
	 To0NZ0G4y6Ui5vo3ENcT6BH+brx/oOjKv00rkNaXKiR7kX9pDwJuJOIIJI8obqPbslVNH
	 yGeDU3g3bZbJlCUUkcj6dZ1tzi0bhP/E1PSgyneTW75utZWj9ZNXqeCWQdJQsJM2Nq8y0
	 2cQndx+0PWg4LY3ER1xQx8rSlFvu04FIS+9gAyPJsLlUqJQKNIbdxpEi2x5XafZqouxjq
	 R9rMOnpKjqcaPBYVQfq+edM4XrH/mJXP3af/b7Kt10M6TrvMDe2K6NU3ofZBxA2UL4Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797445733;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=335KlV50zTkfRGdhZnej23GGKC1rp7+WoqXqsc3WzDc=;
	b=SbwnF80tTBfAsUOOrNuFfhQEpoSyHYZF6syJvlcXGwGakEFWYYedrU6TA5DXBKXqx+dB
	 /Bipv7sd7drxVC3Pz74H/DZsJYA+hfrltbgPE1pZwj9AQqh25Jy23RkaBpOHJuVcUpBR2
	 lVPiUwbJdNaESAWELp3Q/OvRL8ctDNParsFnkk/6yI2Um64OFJF/2USOcDoJ2ylnWxfLR
	 u8Cvqfc/UxKgGu28njVMJz6dCueoiGUqfoWo/3o+Q3N/yagIPxlQhQKCuNeb4xxMlnk0e
	 lVxE1tfPPwjvTXORHlys7mBGMhdfzFWMaPH80AHpV3JZIhIihEPBMxQfCe2mV3jlsKQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=ikotaslabs.com;
	spf=pass smtp.mailfrom=ikotaslabs.com;
	dkim=pass header.d=ikotaslabs.com header.i=@ikotaslabs.com header.a=rsa-sha256 header.s=google header.b=glxclHgU;
	arc=none smtp.remote-ip=74.125.82.175
Received: from mail-dy1-f175.google.com (mail-dy1-f175.google.com [74.125.82.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C979606A31D
	for <linux-sctp@vger.kernel.org>; Wed, 16 Dec 2026 18:28:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8C979606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=ikotaslabs.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ikotaslabs.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ikotaslabs.com header.i=@ikotaslabs.com header.a=rsa-sha256 header.s=google header.b=glxclHgU
Received: by mail-dy1-f175.google.com with SMTP id 5a478bee46e88-387486ad5abso4144718eec.0
        for <linux-sctp@vger.kernel.org>; Wed, 16 Dec 2026 10:28:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ikotaslabs.com; s=google; t=1797445730; x=1798050530; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=335KlV50zTkfRGdhZnej23GGKC1rp7+WoqXqsc3WzDc=;
        b=glxclHgULCrxyEyJz9t4Ar4oFVzofMJ5Po1nPCN2dUmfHNBjUzeD1esi9PyvSscbji
         cPMn+4ZTJbQzsaro+pEdOGqIp15j98MEGoMvrDMZMPgM+6WVEBYXqRXtezf5neESTdCT
         9wFVJtSSzJD0t74ACK7nXcZ+8/FdV2mTI/hgR0c7WdOWjSFs5uSFtqbmrVWQAPBs6BTR
         T+PSPGnBDGdRa3iC175ckF0ebAnd6IQ3vUNPwjY+9pjaAZBZZJ1+iV2rxTmtf9zuCzKq
         xRVFXptnCcgUSjdIgg3Sa05hgw8MuWkejb3PkFFnYNtAdTs5VTJaYGfjnaf1DoTZ40va
         Pb/A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797445730; x=1798050530;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=335KlV50zTkfRGdhZnej23GGKC1rp7+WoqXqsc3WzDc=;
        b=FCjCTBl487hhLDQLOuaUX31yK6pbtjcSUCTHJ2Jf2+53HQRFAwiPTY5JfJtOVXZcZf
         sQIS2gWjs42j4Cn8p21YB6Uo7fz6p9cwyZqD0YQIq8YkGDZsIhL+eiC0xFWmLG3qGgL/
         Gr+o6PVXg3MoYPC2Qlcp7oJ3ROxB+bxqfGI44JwJFs51QWkQxjytMDLP67jr9w/aMxQp
         m38gPoIK0l/LAECTddd06lWsEixsOwXZ8IL3wrzL2LuwmvNdqkgrRLu7zxz2uHIPRjML
         mNnN+55jmgO4ByB7JIjUEXuN1NQzGcZj1/6HKcwspv51mL73+gLobp50UEXmyF9oRTvq
         dNiA==
X-Gm-Message-State: AB4q+uG6FJg2dksSqAXVWfog7vtYrsjsixqkbqj7B+HPCds66pkkuZiL
	2EVEqWcD8qTAMKKq6e/65FWAvNqlgAwBBUQJu13ZxUACRqtKB8Z4HdLz6W+ZBXfp8Iri
X-Gm-Gg: AZFdTZetmj86IurCb6hu1U3R5uzfN/J2NHNLCbjaKj+m7tNkkvMVgo24r26BlfuNk6l
	BDu0+/s+3BceEw4Ld5gg3Y3b7HIcTDBnTLoiOh0s9dh50tj3+Y14T/AskAiVaPIi+KM0JH+nwMZ
	oO1Osks58OP1fUANw5whMDq4HMLQbK7SkFUbsgC1mc6OtSAoIpMpBIo1NNyvTDEd76fV9/tU4DQ
	HEdFpLN3wqGHcne9GcB/CMDRSpz/V6KT6TfjQH5sI/vc5qVpjQJweWIDluVUrzQAHCLUsjv1X1C
	N6q5Rot2V9we7Kv6Mdx7uYch+2jEONatYmwfJf7hAikgxw0VtSsqA4eoeyj1f3TcwF8lwEbIoK4
	hvdYdzyx83By+qn3+tqY1dfAY9oJK37hnK1wt83HHOx3nXSL6P4aAcqHOWPIzK2azbE52+KrW5e
	r9xCV1Ci2J18FJY+o9Xvy3fZXvU/YZgWJZXuGK+n7nHpEfVMaV1UUylK6A0PhBWIVaGpi/CuFb/
	tMSc4fSNMR7X1SUzvbsEWoxADMZlW/HtHDJBJkCzBFnTA4hOdGhF4Nxwv1o/aCh6++gC+ptxDiJ
	/9ou8cyo27ToPFAZcWgGlgg3RJelrizg9IC4rcVtoMRx+PA26trEoSXq0cshWBZE45HXuDm4PsA
	grdRbd/NbHPwsBcHaq7avgcK5KZA4EIX2SwHEP6qbESMLAX5541xHfH1KZzLI3XG+iYgHegIELh
	AIPoPUzh+54so913jBh+9AVZ4N9V+cJ4Dg486GkZc=
X-Received: by 2002:a05:7300:238e:b0:387:4726:abb3 with SMTP id 5a478bee46e88-38a543485edmr3977688eec.29.1797445729524;
        Wed, 16 Dec 2026 10:28:49 -0800 (PST)
Received: from gx81.tail3ecf1.ts.net ([240b:11:99c0:1c00:9e6b:ff:fe84:e26e])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a619ea61esm3919883eec.2.2026.12.16.10.28.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 10:28:49 -0800 (PST)
From: Ryosuke Iwahashi <ryosuke@ikotaslabs.com>
To: marcelo.leitner@gmail.com,
	lucien.xin@gmail.com
Cc: linux-sctp@vger.kernel.org,
	netdev@vger.kernel.org,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	willemb@google.com,
	horms@kernel.org
Subject: [PATCH net v3] sctp: preserve linked associations on send errors
Date: Thu, 17 Dec 2026 03:28:43 +0900
Message-ID: <20261216182843.515742-1-ryosuke@ikotaslabs.com>
X-Mailer: git-send-email 2.56.1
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

An addressed send can create an implicit association and then drop
the socket lock in sctp_wait_for_sndbuf(). Another sender can find
the association through the transport hash and establish it. If the
creating send times out, sctp_sendmsg() frees the association and
the other sender loses its connection. Holding a reference keeps
the object allocated but does not prevent this teardown.

Check whether the association is linked to the endpoint instead of
inferring this from the error code. On error, free a new association
only if this socket still owns it, it is alive and its list node is
empty.

The association state alone is insufficient. If building INIT fails,
the association can reach COOKIE_WAIT without being linked. Conversely,
a linked association can return to CLOSED when T1-init expires.

A single send that fails with -EFAULT after registration can now
leave the association alive. If both sends wait for buffer space
before registration, the creating send can still free the association
and the other send can still fail with -ESRCH.

On IPv4 loopback, the established association survived the creating
send's timeout in six of six runs with the fix and none of six without
it. The IPv4 and IPv6 SCTP VRF selftests passed on x86-64 with KASAN
and lockdep enabled.

Fixes: 4f0087812648 ("sctp: apply rhashtable api to send/recv path")
Suggested-by: Xin Long <lucien.xin@gmail.com>
Cc: stable@vger.kernel.org
Signed-off-by: Ryosuke Iwahashi <ryosuke@ikotaslabs.com>
---
v3:
  - Check endpoint list membership in sctp_sendmsg() in place of
    the CLOSED test. Update the comment and put the two-waiter
    limitation in the commit message.
  - Sashiko flagged two regressions in v2. I reproduced both and
    tested v3. After an oversized INIT failed with ENOMEM, rebinding
    the port after close succeeded in 3/3 runs on v3 and 0/3 on v2.
    With listen() during an interleaved handshake followed by T1-init
    expiry, the next incoming connection succeeded in 3/3 runs on v3
    and 0/3 on v2.

v2:
  - Limit the change to sctp_sendmsg() as suggested by Xin Long.

v2: https://lore.kernel.org/netdev/20261215163547.1009512-1-ryosuke@ikotaslabs.com/
v1: https://lore.kernel.org/netdev/20261207195516.1108605-1-ryosuke@ikotaslabs.com/

Codex helped identify the original race, implement the change and
test it in local VMs. Codex, Claude and Gemini assisted with drafting
based on the diff, review and test results.

 net/sctp/socket.c | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/net/sctp/socket.c b/net/sctp/socket.c
index e97eb78e2..c807c5b09 100644
--- a/net/sctp/socket.c
+++ b/net/sctp/socket.c
@@ -2066,9 +2066,9 @@ static int sctp_sendmsg(struct sock *sk, struct msghdr *msg, size_t msg_len)
 
 			asoc = transport->asoc;
 			new = true;
-			/* sctp_sendmsg_to_asoc() may release the socket lock,
-			 * and the new asoc can be peeled off meanwhile.  Hold
-			 * it, and free it on error only if sk still owns it.
+			/* sctp_sendmsg_to_asoc() may drop the socket lock.
+			 * Hold the asoc across the call. Another sender may
+			 * have added it to the endpoint in the meantime.
 			 */
 			sctp_association_hold(asoc);
 		}
@@ -2093,7 +2093,8 @@ static int sctp_sendmsg(struct sock *sk, struct msghdr *msg, size_t msg_len)
 	/* Send msg to the asoc */
 	err = sctp_sendmsg_to_asoc(asoc, msg, msg_len, transport, sinfo);
 	if (new) {
-		if (err < 0 && err != -ESRCH && asoc->base.sk == sk)
+		if (err < 0 && asoc->base.sk == sk && !asoc->base.dead &&
+		    list_empty(&asoc->asocs))
 			sctp_association_free(asoc);
 		sctp_association_put(asoc);
 	}
