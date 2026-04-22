<div class="subpagebg" style="background-image: url('<?= base_url() ?>uploads/<?= $header_imgs[0]->careers_image ?>'); background-size: cover; background-repeat: no-repeat;">
    <div class="cust-container">
        <div class="row">
            <div class="col-md-12">
                <h3>Careers</h3>
            </div>
        </div>
    </div>
</div>
<div class="breadbg">
    <div class="cust-container">
        <div class="row">
            <div class="col-lg-12 col-md-12">
                <nav aria-label="breadcrumb position-relative">
                    <ul class="breadcrumb mb-0">
                        <li class="breadcrumb-item"><a href="#">Home</a></li>
                        <li class="breadcrumb-item active" aria-current="page">Careers</li>
                    </ul>
                </nav>
            </div>
        </div>
    </div>
</div>
<div class="cust-container">
    <div class="pt-3 pb-3 cmscontent contactbox">
        <div class="row">
            <div class="col-lg-12">
                <h3 class="mb-4">Find Your Career / Work with Us</h3>
            </div>
        </div>
        <div class="row bookflight">
            <div class="col-lg-12">
                <div class="table-responsive">
                    <table class="table table-bordered table-striped">
                        <tr>
                            <th>S.No.</th>
                            <th>Job Description</th>
                            <th>Action</th>
                        </tr>
                        <?php
                        $i = 0;
                        foreach ($jobs as $row) {
                            $i++;
                            ?>

                            <tr>
                                <td><?= $i ?></td>
                                <td>
                                    <h4><?= $row->job_title ?></h4>
                                    <p><strong>Experience :</strong> <?= $row->experience ?> | <strong>Work Location :</strong> <?= $row->location ?></p>
                                    <?= $row->job_description ?>
                                    <p class="org-col"><small><i class="fal fa-calendar-alt"></i> Job Posted Date : <?= $row->posted_date ?></small></p>
                                </td>
                                <td valign="middle">
                                    <a href="<?= base_url() ?>careers_view/<?= $row->slug ?>" class="btn-apply-job">Apply Now</a>
                                </td>
                            </tr>
                        <?php } ?>

                    </table>
                </div>
            </div>
        </div>
    </div>
</div>


