Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.171
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798658018;
	b=4kIdIiSBoKlu7mADt8RfOqUY1n2x++PmBZPfA31aNKKkxzF5iaPkpUJIpEYG5DOLoYVs
	 7/68oV0R4khTV8hZx5kgO75cQlM1oqdQowd6fgoY+WQGiV9aCMAIfHmuB7FtP0dJRUzkV
	 oPpNUwQCPA3YBHRZ6cBnh4nOZ9biZ0F7rLQlZD0wOXPMZAGrQo0VJD1arwEDcRMl6hue4
	 7/Zh2mMov+Vc3X6DToSipALuWWdQ4wK/gmImrkHDL2C0Glxn0lvDG3HpQfJf8Hnla2bAp
	 BQn2lMNHq4euMGFx9UF58NhtnQU0/+rhURSNAoByOvcegrwxJvyh6FZCoSFY7GhPs9Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798658018;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=60hJ9hCV4pxIo4PBM48PNAtPeD5enr/Y04TCWCBlN/8=;
	b=F07mfsCgKCjZEW3z+wSen+zb7CtWQFtPVta5J4LhyLJ4X+LMS/0fy607pRYVS7CEckrX
	 a+ztZKex6DDuFV8z07LlXdRFOlC7wRJyd4vyy6i91IcPkj4tt6VCcuSj788ZsxPtyFyTV
	 fj9CDnkTXzjgCHhkytFk8n4IPpso5CD1onHGxjf/EM6yQYRgjerP7FzwBaxjX0AWh1ZSM
	 k9lrpF0CAHE9mji6klFWHpGy747hQmwIipUY7Tpj4cVj4x4FApygatyeCksZX1lnJoOWK
	 gMBvdTVE1jDfjf7K5C3PgTKwfq97enbGJY+pFEX/8UwZo9Kx48lz+Xhv08ZrQ7GBG7w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lu2RJJqn;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.171
Received: from mail-pf1-f171.google.com (mail-pf1-f171.google.com [209.85.210.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 071FB606A31F
	for <linux-sctp@vger.kernel.org>; Wed, 30 Dec 2026 19:13:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 071FB606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lu2RJJqn
Received: by mail-pf1-f171.google.com with SMTP id d2e1a72fcca58-8f27d31fc4cso4912371b3a.0
        for <linux-sctp@vger.kernel.org>; Wed, 30 Dec 2026 11:13:37 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798658017; cv=none;
        d=google.com; s=arc-20260327;
        b=Aq+1Pdgmnyd8FkrcvpH4pFWJ0L6aVY2z84XMgDl7CYJtXNg41OdDEFrfR4QpLoXfCK
         7Sq5twZPOsUWQPSXU1dk/RgZpRLR+CDPdlVIqLqmi3AW8bVo86t+zQ1/g4YVc9okwf0d
         noUONO3DYSpxpTdBlvnclv7zufVtqt98D8M0I63Aw1lmmfpv+8obEEALDn1SPVBxShnj
         ch/GXE0rVM1v1I+oyQt+8UuTqJG9kZkNuDUSKxZGx3AFNC9Gu6ump+OChKlwH2zkCp1X
         ox6h3VXx01kS+gPcmnZaQMWkrK395J+wWUl5+7Kwd8KMSyGwP2fel1wpUkoK0NrWPQND
         emaw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=60hJ9hCV4pxIo4PBM48PNAtPeD5enr/Y04TCWCBlN/8=;
        fh=m4XHULfv8JqP7l2sOsgyP/8eP3R9Gx+9seRiTb9WmT8=;
        b=dunW3tqXBlF/lPiArUveD43oobFhElKq2n0uuNHQVr1lD2VEZhVMSKM0WyH2KnAL/p
         0GeLrStHtr+SB5ChuPhNKLhXIRWrp66zQfkvWruPID1dIITiOB/qiKPqOhynxoSu9R9y
         cej9Con+QwcYKDAl8Rc6ReVVUMA+nMQK0DiK3+Jyxo2cdHXzZ9VBusnj0p+7rQTG3HrP
         cJ0kOHKWwYwaBkE1PLGRkdDPmSSi6pHukuxC8R8zYXwpf7m1hZnLjQapgO9PKdAk3qoO
         wlfalkjaeS6BFGQLGgtTXteUpdMfblKlJ7Yb+4hxNFoCilOLgK6pqLuNxH83ipB/yO+h
         +e7A==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798658017; x=1799262817; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=60hJ9hCV4pxIo4PBM48PNAtPeD5enr/Y04TCWCBlN/8=;
        b=lu2RJJqnhHBi8Gk8xJOYHgArmQZ7GeLqLELwNpEgV5WiB5fJHwHMMUbTOd7wvzz2P3
         KFpY8/FdHX+9kPpoq/dU2PRjNfT/r0ktmmx1J7dOfzydGrOLhWiNJbBIZDPROfJnLGP8
         zCT4xFxBJ6qdJUqSYqzgXwEJEUUJIvlzSAJNzg5k6QoSooKWaqMW1jfvsnpXqqVn7nfc
         lQbOAafTOwRG7UfmNyFXCtw819z8ulb4EsUYf2j9h8u/RGsjdvAMEHi8Vcnp0FO+gE9Y
         EeWY6JRv0x5twl8abxhDnFeQZzN7UTVzNddSnrv8tAIQolEPqY2Jxl+fDbpC+0k2J9zv
         Z7IA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798658017; x=1799262817;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=60hJ9hCV4pxIo4PBM48PNAtPeD5enr/Y04TCWCBlN/8=;
        b=GTv/ivPCNhk7Xg5hdsbqzRZJG2GQUms19YW1mzCOTBHOqo4dWNJjpDnfO7eXRDss+n
         Fu8o/nZuoCC3iSOkoOn6hZtVWegRo7kPUFBLVHdiyDkifB7WJmNxa7xJaiCMDgWsNAYn
         VwTWnZqC0Q7LCMJw8E+EDE8P6z9+5LAmJdk4/9FaprQL/bxI9gOuz8ANodayc/Q2WVTR
         RH1IaoHeD0VTSX5PhDVQFf9IcG0efXtEYT4QN0Y5XFWLnCjv14fWusKGLWQknQTfihlA
         IWXs80NVU3Bb3xu5n4F7KFAYhvR5swHGgZ//88RoqYSQeZkbbZrsQD5F+qD05tfogdbc
         cing==
X-Forwarded-Encrypted: i=1; AL+hErFhuc8E3zZdroJEPdAvawk6tGPaJ+56y46PB7IyEBGDi4bgmtEWKV4CvkKcqV58bawiAdEIKs9VrhXh@vger.kernel.org
X-Gm-Message-State: AB4q+uGTW250K5o3VJmmbww5KwPiG/HOPc+A9kp1y9gn2wvCbIJITqfb
	s/tRWRSY5GwyUdbjdp2WQLI7HR5holhct3hMSpm6SLyd9fuwcYrwCWfGyzM5Dfd0Z9gNoqrHGK+
	s+/HX1slXgQZZ0MxhRj7itFg117EM1Zc=
X-Gm-Gg: AZFdTZeMdyMkuo8HfpUv7u6Dc7kAqeM4T3idkKufNNh4DJcA9m1LuOt2N+wUyvPP/KK
	HPxQYwlUURwAp2y7wW4P+LQyDLdehuKTb0wR6KPHFWnuQjSzwu3H0QEVA9f2VKjN5MWR/5+Xp5z
	PNTwfrMY2s9LiC3bZtsdwA8ZKQMqLQnXSq3s4YDWOJQHzwT60MQ4+LF/n8oqm+T/2aJxrfLB/G8
	E74WYfLenMtZV9aEm/MEjHd1M5OfJYaioVFv7O5rTdqqeOt271NyvNbuOsSLus7X0JhDmzZ226U
	KCJOhx+RqttsrRMtcmq4X5tsJI3ygXDewjhIclPKNqpL92GnVh3Xbkip5iL3wyty0xKSQQpcJxx
	HTPYjCgEmM2pI3jRsdfIQnm2Qrzq2zlq86C+OEmZD2BRqr/rpAl0D2xU5eLHwmEqDRWZDiCNwC6
	4BPTUQKMM6OA2dNEV+scZN15FOHdG0y+gMHVvSoYG2ZW1LG0LfxbwPkMt3Dg==
X-Received: by 2002:a05:6a00:430b:b0:8e1:db8a:55d7 with SMTP id
 d2e1a72fcca58-8f274c0944bmr21964871b3a.8.1798658017367; Wed, 30 Dec 2026
 11:13:37 -0800 (PST)
X-Mailing-List: linux-sctp@vger.kernel.org
List-Id: <linux-sctp.vger.kernel.org>
List-Post: <mailto:linux-sctp@vger.kernel.org>
List-Help: <mailto:linux-sctp+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sctp+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sctp+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sctp+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261223012403.3843534-1-zhenwenliang@google.com>
 <179833607844.179043.18280164425399343473@kernel.org> <willemb.10e81cb3fdb4@google.com>
In-Reply-To: <willemb.10e81cb3fdb4@google.com>
From: Xin Long <lucien.xin@gmail.com>
Date: Wed, 30 Dec 2026 14:13:23 -0500
X-Gm-Features: Aa3M54pRUgk-eOt2MWKwlr6NO5A9sRR7L7huSreRw12xH9wq-Zi6OQRvVDjTw6g
Message-ID: <CADvbK_fRj8VRndkXtU9+jtKtZ8jOQOZAECa=dkJEiASEfOVw0g@mail.gmail.com>
Subject: Re: [PATCH net] sctp: wake all asoc waiters when the association is freed
To: Willem de Bruijn <willemb@google.com>
Cc: netdev-bot+sashiko@kernel.org, zhenwenliang@google.com, 
	linux-sctp@vger.kernel.org, netdev@vger.kernel.org, marcelo.leitner@gmail.com, 
	davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, 
	horms@kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 30, 2026 at 1:43=E2=80=AFPM Willem de Bruijn <willemb@google.co=
m> wrote:
>
> netdev-bot+sashiko@ wrote:
> > Thank you for your contribution! Sashiko AI review found 1 potential
> > issue(s) to consider.
> >
> > Critical: 0 =C2=B7 High: 1 (1) =C2=B7 Medium: 0 (1) =C2=B7 Low: 0 (1)
> >
> > If you believe none of the issues are legitimate, please reply to each
> > issue of Medium severity or higher and explain why the AI is wrong.
> > If any of them are legitimate and you plan to respin, please let patchw=
ork
> > know by including "pw-bot: cr" as a separate line at the end of your re=
ply
> > (one such reply per series is enough).
> >
> > - [High] The fix does not cover a peer abort when the association is no=
t
> >   freed.
>
> I suspect that the issue is real, but also pre-existing and as such
> not a blocker.
>
> Also, the Sashiko mitigation itself is likely faulty.
>
Agreed. We should address it in a separate patch with more testing.

Acked-by: Xin Long <lucien.xin@gmail.com>

Thanks.

> > Pre-existing issues:
> > - [High] This problem wasn't introduced by this patch, but a sender
> >   blocked in sctp_wait_for_sndbuf() on a newly created association is=
=E2=80=A6
> > - [Medium] This problem wasn't introduced by this patch, but
> >   sctp_wait_for_sndbuf() (net/sctp/socket.c:9353-9381) can consume an=
=E2=80=A6
> > - [Low] This problem wasn't introduced by this patch, but the comment i=
n
> >   sctp_cmd_new_state() (net/sctp/sm_sideeffect.c:895-899) no longer=E2=
=80=A6
> >
