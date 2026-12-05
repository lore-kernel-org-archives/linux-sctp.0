Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=109.224.244.31
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796481900;
	b=kJGr1SdwCv8BggfePY69K26Kx7TT0i2K6bx+vq80MgP6cVEUAc+zVndfWlYoZx6mypS4
	 mJQ0hxJLSxka+aIopC9HzjMZZ+suK1hOp3+9sSluYGIhjIaVeglx9zZNaxqNxl6xu7YFH
	 SfYOSZD9G8UaZgiX6K/FvXgqKA3bYYInglEtjPasxG+LPhYfhTgONmH4Zpp0ecOPxQvWa
	 eELlTHOKTt6PbLmQY0FpYMBxj+eg0eOTsfJ51lkJfJ6cECsHk5pkUN5bn3fauFRyWP76W
	 HQ7s+pBLnpyri1fSocaRbgmmrJE3qt2YwGBwOK4GpsOpxMNsmtsPsE3ZNcONJl9nexA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796481900;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 Feedback-ID:X-Pm-Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=ckb6YqGWG/xCQ2b1yVU1KOyTAP3Q0TFEJtDKOwR+RVQ=;
	b=WeTMt7aQ1rw/JTC/TG2r5z1xZuGK4XHl0vCRzOeyc10OF+MnshHpfei2Ln4IOBPool3D
	 mTQs92BfS2zZ+PEivXqTzrfkvncRyDDNyMiqbF+iO5skiFVaXjuBWmuraRoltC0N23w4y
	 wq43dKqc7ynWPO+LWm37+nhkKP/fLzg+NhWrUbzAsapE7CSUlw8ZEk7P4hdJuPKWC+9PA
	 sFafBNvXe3hUX/FO/JWuqMOlF+jn+XtLjpYgUO2ea+mDdD9qfAMMx3xgA1dgLoDgMu28W
	 wrAWe8aPa5LKUi+1Yn8VYU7FBtAhHUkY6fyKR4h6Fkb41YczlhMoZB7mrRM0r0ko7KQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=proton.me;
	spf=pass smtp.mailfrom=proton.me;
	dkim=pass header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=sBhwFZ3n;
	arc=none smtp.remote-ip=109.224.244.31
Received: from mail-24431.protonmail.ch (mail-24431.protonmail.ch [109.224.244.31])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 765F3606A332
	for <linux-sctp@vger.kernel.org>; Sat,  5 Dec 2026 14:44:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 765F3606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=proton.me
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=proton.me
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=sBhwFZ3n
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=proton.me;
	s=protonmail2; t=1796481896; x=1796741096;
	bh=ckb6YqGWG/xCQ2b1yVU1KOyTAP3Q0TFEJtDKOwR+RVQ=;
	h=Date:To:From:Cc:Subject:Message-ID:Feedback-ID:From:To:Cc:Date:
	 Subject:Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
	b=sBhwFZ3nobLOMk6jTtFyYX9EA7D2N3vD4HmX8Ngg9t4vLflooafPmMk8iawj+V7ge
	 o8rNvCFScJ1HqHpdjrg7uWbcUxH3die8e9CFohb3G05j5OKLetNIs1+rvh2I2t8918
	 kcpO4t7HSBXWPsW1IP5oWXNKnclTAe99AlnqwVL9f4rhnOdDpZ9x9+OFzXDuedk45K
	 CfyuOydZXd5VTTxi/10Lbb/J8yTGnIj2sUIMGl+U6G066YFifWzmciTFSNNWjeRdWs
	 qqu0+0izkeCYO5VN+AU+vLH16TtLnn/LjK8OfBAVlQIaYhySmruKeZUhES0S+qf+9k
	 3XItWuclj6Z3w==
Date: Sat, 05 Dec 2026 14:44:48 +0000
To: Marcelo Ricardo Leitner <marcelo.leitner@gmail.com>, Xin Long <lucien.xin@gmail.com>, "David S . Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, Willem de Bruijn <willemb@google.com>
From: "Shu Takahashi (Velcore Consulting Inc.)" <kq5y@proton.me>
Cc: "linux-sctp@vger.kernel.org" <linux-sctp@vger.kernel.org>, "netdev@vger.kernel.org" <netdev@vger.kernel.org>, "stable@vger.kernel.org" <stable@vger.kernel.org>
Subject: [PATCH net 1/2] sctp: copy only the error cause into a remote error notification
Message-ID: <20261205144434.28458-1-kq5y@proton.me>
Feedback-ID: 166749768:user:proton
X-Pm-Message-ID: 0d176bcc104f5e957d67d6953ba456aee7268d2e
X-Mailing-List: linux-sctp@vger.kernel.org
List-Id: <linux-sctp.vger.kernel.org>
List-Post: <mailto:linux-sctp@vger.kernel.org>
List-Help: <mailto:linux-sctp+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sctp+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sctp+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sctp+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

From: Shu Takahashi (Velcore Consulting Inc.) <kq5y@proton.me>

sctp_cmd_process_operr() builds one SCTP_REMOTE_ERROR notification for
each error cause of an ERROR chunk, and sctp_ulpevent_make_remote_error()
builds it with skb_copy_expand() of chunk->skb, which still holds
everything from the current cause to the end of the packet. The copy
is only trimmed to the cause afterwards, so each notification keeps a
buffer as large as the rest of the chunk, and the copying done for one
chunk grows with the square of the number of causes in it.

Allocate the notification for the cause's own length and copy only the
cause into it.

OpenAI Codex and Anthropic Claude assisted discovery, source analysis,
patch preparation, and validation. The submitter reviewed the code and
results.

The reproducer was runtime-tested before and after the fix. Notifications
were byte-identical when all notifications fit in the receive queue, and a
maximum-size ERROR chunk no longer caused the quadratic copy cost. On
current net, focused W=3D1 net/sctp builds under allyesconfig and
allmodconfig completed without warnings. Full W=3D1 builds were attempted
but GCC 14 stopped in unmodified lockdep, x86 callthunks, and CODA code
before completion. No upstream SCTP selftest covers remote-error
notifications; kernel selftests were not run.

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Cc: stable@vger.kernel.org
Signed-off-by: Shu Takahashi (Velcore Consulting Inc.) <kq5y@proton.me>
---
 net/sctp/ulpevent.c | 26 +++++++++++---------------
 1 file changed, 11 insertions(+), 15 deletions(-)

diff --git a/net/sctp/ulpevent.c b/net/sctp/ulpevent.c
index 8920ca92a0115..da899e8168d91 100644
--- a/net/sctp/ulpevent.c
+++ b/net/sctp/ulpevent.c
@@ -389,27 +389,23 @@ sctp_ulpevent_make_remote_error(const struct sctp_ass=
ociation *asoc,
 =09/* Pull off the ERROR header.  */
 =09skb_pull(chunk->skb, sizeof(*ch));
=20
-=09/* Copy the skb to a new skb with room for us to prepend
-=09 * notification with.
+=09/* Copy only this cause into the notification, not the rest of the
+=09 * chunk.
 =09 */
-=09skb =3D skb_copy_expand(chunk->skb, sizeof(*sre), 0, gfp);
-
-=09/* Pull off the rest of the cause TLV from the chunk.  */
-=09skb_pull(chunk->skb, elen);
-=09if (!skb)
+=09event =3D sctp_ulpevent_new(sizeof(*sre) + elen, MSG_NOTIFICATION, gfp)=
;
+=09if (!event) {
+=09=09skb_pull(chunk->skb, elen);
 =09=09goto fail;
+=09}
=20
-=09/* Embed the event fields inside the cloned skb.  */
-=09event =3D sctp_skb2event(skb);
-=09sctp_ulpevent_init(event, MSG_NOTIFICATION, skb->truesize);
-
-=09sre =3D skb_push(skb, sizeof(*sre));
+=09skb =3D sctp_event2skb(event);
+=09sre =3D skb_put_zero(skb, sizeof(*sre));
+=09skb_put_data(skb, chunk->skb->data, elen);
=20
-=09/* Trim the buffer to the right length.  */
-=09skb_trim(skb, sizeof(*sre) + elen);
+=09/* Pull off the rest of the cause TLV from the chunk.  */
+=09skb_pull(chunk->skb, elen);
=20
 =09/* RFC6458, Section 6.1.3. SCTP_REMOTE_ERROR */
-=09memset(sre, 0, sizeof(*sre));
 =09sre->sre_type =3D SCTP_REMOTE_ERROR;
 =09sre->sre_flags =3D 0;
 =09sre->sre_length =3D skb->len;

base-commit: e9d78fc6741ac06d438cf64e314c28e57014432a
--=20
2.56.0


